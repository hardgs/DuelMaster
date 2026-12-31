-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67712104, "Marincess Crystal Heart", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's monster effects while this card is in the Extra Monster Zone.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "damage_step",
    mandatory = true,
    description = "During the Damage Step, if this card battles an opponent's monster, that opponent's monster is unaffected by card effects, except its own.",
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When this card, or your \"Marincess\" Link Monster this card points to, is targeted for an attack: You can send 1 \"Marincess\" monster from your hand to the GY; for that battle, your monster cannot be destroyed by battle and you take no battle damage.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "marincess" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
