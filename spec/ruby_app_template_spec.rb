# frozen_string_literal: true

RSpec.describe RubyAppTemplate do
  describe ".run" do
    it "defaults to world" do
      expect(described_class.run({})).to eq("Hello, world!")
    end

    it "uses the name from the environment" do
      expect(described_class.run({ "NAME" => "Ada" })).to eq("Hello, Ada!")
    end
  end
end
