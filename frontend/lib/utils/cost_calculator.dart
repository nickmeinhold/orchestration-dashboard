/// Token-to-USD cost calculation utilities.
class CostCalculator {
  static const Map<String, ModelPricing> pricing = {
    'claude-opus-4-6': ModelPricing(inputPerMillion: 5.0, outputPerMillion: 25.0),
    'claude-sonnet-4-6': ModelPricing(inputPerMillion: 3.0, outputPerMillion: 15.0),
    'claude-haiku-4-5': ModelPricing(inputPerMillion: 1.0, outputPerMillion: 5.0),
  };

  static double calculateCost(String model, int inputTokens, int outputTokens) {
    final p = pricing[model] ?? pricing['claude-sonnet-4-6']!;
    return (inputTokens / 1000000) * p.inputPerMillion +
        (outputTokens / 1000000) * p.outputPerMillion;
  }

  static String formatCost(double cost) {
    if (cost < 0.01) return '\$${cost.toStringAsFixed(4)}';
    return '\$${cost.toStringAsFixed(2)}';
  }

  static String formatTokens(int tokens) {
    if (tokens >= 1000000) return '${(tokens / 1000000).toStringAsFixed(1)}M';
    if (tokens >= 1000) return '${(tokens / 1000).toStringAsFixed(1)}K';
    return tokens.toString();
  }
}

class ModelPricing {
  final double inputPerMillion;
  final double outputPerMillion;
  const ModelPricing({required this.inputPerMillion, required this.outputPerMillion});
}
