-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4965193, "Chasma, Dragon Ruler of Auroras", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 Level 7 \"Dragon Ruler\" monster from your Deck to the GY and detach 1 material from this card; this effect becomes that sent monster's effect that discards itself to activate.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster", level = 7 } }) == false then return false end
      if kit.pay(g, { op = "detach", n = 1 }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle, or if this card in its owner's possession is destroyed by an opponent's card effect: You can Special Summon 1 Level 7 \"Dragon Ruler\" monster from your GY or banishment.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { names = { "dragon ruler" }, race = "Dragon", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
