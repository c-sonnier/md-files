# Seed initial categories
categories = [
  {
    name: "Claude",
    slug: "claude",
    description: "Claude system prompts, project rules, and configuration files for Claude AI.",
    position: 1
  },
  {
    name: "Agents",
    slug: "agents",
    description: "Autonomous agent instructions, policies, and playbooks.",
    position: 2
  },
  {
    name: "System",
    slug: "system",
    description: "Base system prompts and defaults for AI applications.",
    position: 3
  },
  {
    name: "Tools",
    slug: "tools",
    description: "Tool schemas, usage documentation, and integration guides.",
    position: 4
  }
]

categories.each do |attrs|
  Category.find_or_create_by!(slug: attrs[:slug]) do |category|
    category.name = attrs[:name]
    category.description = attrs[:description]
    category.position = attrs[:position]
  end
end

puts "Seeded #{Category.count} categories"
