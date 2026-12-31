-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80143954, "Altergeist Camouflage", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Target 1 \"Altergeist\" monster you control; equip this card to it. Your opponent cannot target it for attacks, but it does not prevent your opponent from attacking you directly. Negate an opponent's monster effect that activates by targeting the equipped monster. If an \"Altergeist\" card(s) you contro",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "altergeist" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
