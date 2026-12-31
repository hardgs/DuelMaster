-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25311006, "Triple Tactics Talent", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent has activated a monster effect during your Main Phase this turn: Activate 1 of these effects; \u{25cf} Draw 2 cards.",
    condition = function(g) return (g.isMyTurn and g.isMainPhase) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take control of 1 monster your opponent controls until the End Phase.", "Look at your opponent's hand, and choose 1 card from it to shuffle into the Deck" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, who = "me" })
      end
    end,
  }
end)
