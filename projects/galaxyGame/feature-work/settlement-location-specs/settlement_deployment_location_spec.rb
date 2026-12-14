require 'rails_helper'

RSpec.describe 'Settlement deployment preserves location', type: :model do
  let(:celestial_body) { create(:celestial_body, name: 'Luna') }
  let(:location) do
    Location::CelestialLocation.create!(
      name: 'Habitat Valley',
      celestial_body: celestial_body,
      coordinates: '26.37°N 00.42°E'
    )
  end

  it 'survives settlement creation and unit deployment' do
    # Step 1: Create a settlement with a location
    settlement = Settlement::BaseSettlement.create!(
      name: 'Habitat Valley Outpost',
      settlement_type: :outpost,
      location: location,
      owner: nil
    )

    expect(settlement.location).to eq(location)
    expect(location.reload.locationable).to eq(settlement)

    # Step 2: Simulate what SettlementDeploymentService does — create a unit
    # without passing location to the unit (as the current code does)
    unit = Units::BaseUnit.create!(
      name: 'Survey Robot Alpha',
      unit_type: 'robot',
      identifier: 'habitat_valley_robot_1',
      operational_data: { mobility_type: 'wheels' },
      owner: settlement,
      attachable: settlement
    )

    # Step 3: Verify the settlement still has its location
    settlement.reload
    expect(settlement.location).to eq(location),
      "Settlement lost its location after unit creation"
    expect(location.reload.locationable_type).to eq('Settlement::BaseSettlement'),
      "Location record was re-parented to a different model"

    # Step 4: Verify the unit does NOT have a location (current code doesn't assign one)
    expect(unit.location).to be_nil,
      'Unit should not have a location when none is explicitly assigned'
  end

  it 'does NOT re-parent the location when a unit with has_one :location is created' do
    # This tests Claude's concern: does creating a BaseUnit (which also declares
    # has_one :location) cause AR to move the existing CelestialLocation record?
    #
    # Answer from source inspection: NO. The `has_one` on BaseUnit does NOT
    # automatically assign or re-parent locations. It only reads via the polymorphic
    # foreign keys (locationable_type / locationable_id). Since we never set those
    # on the unit, the settlement's location is untouched.

    settlement = Settlement::BaseSettlement.create!(
      name: 'Test Outpost',
      settlement_type: :outpost,
      location: location,
      owner: nil
    )

    unit_id = settlement.base_units.count

    # Create a unit WITHOUT passing location (as deploy_unit does)
    unit = Units::BaseUnit.create!(
      name: 'Test Unit',
      unit_type: 'robot',
      identifier: 'test_unit_1',
      operational_data: { mobility_type: 'wheels' },
      owner: settlement,
      attachable: settlement
    )

    # The settlement's location should be unchanged
    expect(settlement.reload.location).to eq(location)
    expect(location.reload.locationable_id).to eq(settlement.id)
    expect(location.reload.locationable_type).to eq('Settlement::BaseSettlement')

    # The unit has no location because we never set locationable_type/id on it
    expect(unit.location).to be_nil
  end
end
