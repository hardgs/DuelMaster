-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17255673, "Heavenly Gate of the Mikanko", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While you control a monster that is equipped with an Equip Card, all monsters your opponent controls that can attack must attack monsters equipped with Equip Cards. If your \"Mikanko\" monster battles, your opponent cannot activate cards or effects until the end of the Damage Step. At the end of the D",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
