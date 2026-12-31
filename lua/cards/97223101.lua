-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97223101, "That's 10!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a card or effect is activated, except \"That's 10!\": You can place 1 Access Counter on this card (max. 10). Monsters you control gain 100 ATK for each Access Counter on this card. If the 10th Access Counter is placed on this card: You can return this card to the hand, and if you do, Set fro",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Access", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = 100, dur = "end_turn" })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
