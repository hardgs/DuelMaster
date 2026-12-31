-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93506862, "Gishki Vanity", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can discard this card; this turn, your opponent cannot activate Spells, Traps, Spell/Trap effects, or Monster Card effects when a \"Gishki\" monster is Ritual Summoned, or when a \"Gishki\" Ritual Spell Card is activated.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
