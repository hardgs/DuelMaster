-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15721392, "Super Quantal Alphancall Appeal", function(c)
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a \"Super Quant\" monster you control is destroyed by battle: Special Summon 1 \"Super Quantal Mech Beast\" Xyz Monster from your Extra Deck, then you can Special Summon 1 \"Super Quantum\" monster from your hand, Deck, or GY, that is specifically listed on that Xyz Monster in its text, but negate its ",
    condition = function(g) return (g.event.card ~= nil and g.event.card.owner == g.player and kit.matches({ names = { "super quant" }, kind = "monster" }, g.event.card, g)) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "super quantal mech beast" }, race = "Beast", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "super quantum" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
