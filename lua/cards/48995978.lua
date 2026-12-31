-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48995978, "Number 88: Gimmick Puppet of Leo", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you have no cards in your Spell & Trap Card Zone: You can detach 1 Xyz Material from this card, and if you do, place 1 Destiny Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Destiny", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
