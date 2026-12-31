-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52843699, "Simorgh, Bird of Perfection", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, if you Normal or Special Summon a Winged Beast monster(s): You can reveal this card in your hand; immediately after this effect resolves, Normal Summon 1 \"Simorgh\" monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "If this card is Normal Summoned: You can send 1 \"Simorgh\" monster from your Deck to the GY; add 1 \"Simorgh\" Spell/Trap from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "simorgh" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "simorgh" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
