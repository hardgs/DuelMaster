-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33298291, "Dances with Beasts", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an opponent's monster declares a direct attack, while the combined ATK of all face-up monsters they control is 8000 or higher: Special Summon 3 monsters with different original names in Attack Position, 1 each from your hand, Deck, and GY.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 3, max = 3 } }, pos = "attack" })
    end,
  }
end)
