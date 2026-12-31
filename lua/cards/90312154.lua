-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90312154, "Fallen Sanctuary", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: Set 1 \"The Sanctuary in the Sky\", or 1 Spell/Trap that mentions it, directly from your Deck. This card's name becomes \"The Sanctuary in the Sky\" while on the field or in the GY. You can banish 1 Fairy monster from your GY, then target 1 Effect Monster your opponent contr",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Fairy", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", isEffect = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "end_turn" })
    end,
  }
end)
