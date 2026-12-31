-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85758066, "Magical Trick Mirror", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    description = "When an opponent's monster declares an attack: Target 1 Spell in your opponent's GY; Set it to your field.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your GY and send 1 \"Monster Reborn\" from your hand or face-down field to the GY; Special Summon 1 \"Obelisk the Tormentor\" from your GY in Defense Position, and if you activated this effect during your opponent's turn, all monsters your opponent controls that can attack ",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "obelisk the tormentor" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
