-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19688343, "Battlin' Boxing Cross Counter", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a monster effect: Destroy 1 \"Battlin' Boxer\" or \"Number\" Xyz Monster you control, and if you do, negate the activation, and if you do that, destroy that monster, then you can apply the following effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Special Summon 1 \"Battlin' Boxer\" Xyz Monster from your Extra Deck with a differ" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "battlin' boxer" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
