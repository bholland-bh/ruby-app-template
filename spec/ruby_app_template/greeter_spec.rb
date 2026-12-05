# frozen_string_literal: true

RSpec.describe RubyAppTemplate::Greeter do
  describe ".greet" do
    it "returns a greeting for the name" do
      expect(described_class.greet("Ada")).to eq("Hello, Ada!")
    end
  end
end
