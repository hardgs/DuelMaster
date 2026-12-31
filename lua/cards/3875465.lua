-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3875465, "Appliancer Electrilyrical World", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Appliancer\" card from your Deck to your hand, except a Field Spell.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "appliancer" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you Link Summon an \"Appliancer\" Link Monster(s): You can add 1 \"Appliancer\" monster from your GY to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { names = { "appliancer" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a monster declares an attack: You can move 1 \"Appliancer\" monster you control to another of your Main Monster Zones.",
    condition = function(g) return (g.attack ~= nil) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
