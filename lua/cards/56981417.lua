-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56981417, "Spellbook of the Master", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a Spellcaster-Type monster: You can reveal 1 other \"Spellbook\" card in your hand, then target 1 \"Spellbook\" Normal Spell Card in your Graveyard, except \"Spellbook of the Master\"; this card's effect becomes that target's effect.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "spellbook", "spellbook of the master" }, kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
