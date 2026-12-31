-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71036835, "Kuribee", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Kuriboh\" card.)\nWhen this card, or another \"Kuriboh\" monster, you control is destroyed by battle: You can add 1 Spell/Trap from your Deck to your hand that lists the card \"Kuriboh\" in its text.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an opponent's monster declares an attack while you control another \"Kuriboh\" monster: You can change the ATK of all other monsters you control to 0 until the end of this turn, and if you do, negate the attack.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
    end,
  }
end)
