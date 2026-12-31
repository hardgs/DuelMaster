-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89856523, "Brotherhood of the Fire Fist - Kirin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can Set 1 \"Fire Formation\" Spell/Trap Card directly from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "fire formation" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All monsters your opponent controls lose 100 ATK for each face-up Spell/Trap Card you control.",
    stat = { atk = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "spelltrap", faceUp = true }, t, g) end,
  }
end)
