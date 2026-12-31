-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24878656, "Toy Box", function(c)
  c:trigger{
    range = { "hand", "set" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack: You can send 1 face-down card you control to the GY; destroy that opponent's monster.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { faceUp = false } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can activate 1 of these effects; \u{25cf} From your hand, Deck, face-up Monster Zone, and/or GY, choose up to 2 monsters with \"Toy\" in their original names that can Set themselves from the hand as a Spell, and Set them in your Spell & Trap Zone as Spells.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Destroy up to 2 cards in your Spell & Trap Zone." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 2 } } })
      end
    end,
  }
end)
