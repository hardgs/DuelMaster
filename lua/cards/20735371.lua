-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20735371, "Bye Bye Damage", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, if your monster is attacked: Your battling monster cannot be destroyed by that battle, also if you take battle damage from that battle, your opponent takes effect damage equal to double that amount. You can only apply this effect of \"Bye Bye Damage\" once per turn.",
    operation = function(g)
      -- resolves from the printed card text
    end,
  }
end)
