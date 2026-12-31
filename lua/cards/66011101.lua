-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66011101, "Number 60: Dugares the Timeless", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can detach 2 materials from this card, then activate 1 of the following effects; \u{25cf} Skip your next Draw Phase, also draw 2 cards, then discard 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "detach", n = 2 }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Skip your next Main Phase 1, also Special Summon 1 monster from your GY in Defen", "Skip the Battle Phase of your next turn, also double the ATK of 1 monster you co" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
      if opt == 2 then
        kit.op(g, { op = "scaleStat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, key = "atk", factor = 2, dur = "end_turn" })
      end
    end,
  }
end)
