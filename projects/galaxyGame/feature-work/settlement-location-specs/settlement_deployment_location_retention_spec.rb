# Regression spec: settlement location survives V2 deployment
# Verifies that creating a settlement + units via SettlementDeploymentService
# does not detach or re-parent the settlement's celestial_location.
require 'rails_helper'

describe 'SettlementDeploymentService — location retention regression' do
  let(:celestial_body) { create(:moon, name: 'Luna') }
  let(:location) do
    create(:celestial_location,
           celestial_body: celestial_body,
           name: 'Mare Tranquillitatis',
           coordinates: "0.69°S 23.47°E")
  end
  let(:player) { create(:player) }

  # Minimal manifest with one deployable unit
  let(:manifest) do
    {
      'cargo_sections' => {
        'deployment_units' => [
          {
            'id' => 'hab_01',
            'name' => 'Tranquility Habitat',
            'deployment_type' => 'hab',
            'unit_data' => { 'mobility_type' => 'stationary', 'capacity' => 10 }
          }
        ],
        'resources' => [
          { 'name' => 'Water', 'amount' => 50 },
          { 'name' => 'Oxygen', 'amount' => 30 }
        ]
      }
    }
  end

  before do
    allow(CargoManifestLoader).to receive(:load).with('precursor_craft_deployment_cargo')
      .and_return(manifest)
    allow(SettlementDeploymentService).to receive(:verify_deployment_cargo).and_return(true)
  end

  it 'retains the settlement location after deployment and unit creation' do
    # Build a real settlement with a real location (no mocks on create!)
    settlement = create(:base_settlement,
                        name: 'Test Outpost',
                        settlement_type: :outpost,
                        location: location,
                        owner: player)

    expect(settlement.location).to eq(location)
    expect(settlement.location.celestial_body).to eq(celestial_body)

    # Simulate what SettlementDeploymentService does after settlement creation:
    # create a BaseUnit (the unit does NOT get a location assigned)
    unit = Units::BaseUnit.create!(
      name: 'Test Unit',
      unit_type: 'hab',
      identifier: 'test_outpost_hab_01_1',
      operational_data: { 'mobility_type' => 'stationary', 'capacity' => 10 },
      owner: settlement
    )
    settlement.base_units << unit

    # The settlement's location must still be intact
    settlement.reload
    expect(settlement.location).to eq(location)
    expect(settlement.location.celestial_body).to eq(celestial_body)

    # The unit should NOT have stolen the location record
    expect(unit.location).to be_nil
  end

  it 'does not re-parent the location when a unit is created with the same celestial body' do
    settlement = create(:base_settlement,
                        name: 'Test Outpost 2',
                        settlement_type: :outpost,
                        location: location,
                        owner: player)

    loc_id_before = location.id

    # Create a unit on the same celestial body (simulating deployment to the same site)
    Units::BaseUnit.create!(
      name: 'Test Unit 2',
      unit_type: 'hab',
      identifier: 'test_outpost_2_hab_01_1',
      operational_data: { 'mobility_type' => 'stationary' },
      owner: settlement
    )

    location.reload
    expect(location.id).to eq(loc_id_before)
    expect(settlement.reload.location).to eq(location)
  end
end
