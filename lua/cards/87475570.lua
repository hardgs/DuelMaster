-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87475570, "Crystal Master", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; add 1 \"Ultimate Crystal\" monster, \"Crystal Beast\" monster, or \"Crystal\" Spell/Trap from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ultimate crystal", "crystal beast", "crystal" }, race = "Beast", kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
