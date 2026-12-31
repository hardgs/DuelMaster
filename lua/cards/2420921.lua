-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2420921, "Shire, Lightsworn Spirit", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 300 ATK for each \"Lightsworn\" monster with a different name in your Graveyard.",
    stat = { atk = function(g, t) return 300 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { names = { "lightsworn" }, kind = "monster" } }, g) end },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "During each of your End Phases: Send the top 2 cards of your Deck to the Graveyard.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "mill", who = "me", n = 2 })
    end,
  }
end)
