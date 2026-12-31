-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64442155, "Merciful Machine Angel", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 \"Cyber Angel\" Ritual Monster from your hand or field; draw 2 cards, then place 1 card from your hand on the bottom of the Deck. For the rest of this turn after this card resolves, you cannot Special Summon monsters, except Ritual Monsters.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "cyber angel" }, kind = "monster", isRitual = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
    end,
  }
end)
