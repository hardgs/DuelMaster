// GENERATED from 38817295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(38817295, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent controls more monsters than you do: Activate 1 of these effects (but you can only use each effect of \"Ultimate Sky\" once per turn); ● Target face-up cards on the field up to the number of face-up monsters your opponent controls and pay 800 LP for each target; negate their effects un",
    condition: (g) => {
      return (len(g.monsters(g.opponent)) > len(g.monsters(g.player)));
    },
    operation: (g) => {
    },
  });
}, { name: "Ultimate Sky" });
