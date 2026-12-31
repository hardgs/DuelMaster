-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17475251, "Brotherhood of the Fire Fist - Hawk", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card in its owner's possession is destroyed by an opponent's card (either by battle or by card effect): You can Set 1 \"Fire Formation\" Spell Card directly from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spell" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "While you control a \"Fire Formation\" Spell/Trap Card, all \"Fire Fist\" monsters you control gain 500 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ names = { "fire formation", "fire fist" }, kind = "spelltrap" }, t, g) end,
  }
end)
