# Guide: M1110 Joint Assault Bridge

Driver and commander can both work the bridge, from the **ACE self interaction menu** or with one key. Without ACE the same entries are in the **action menu** of the game (mouse wheel). Laying and picking up stand at its end, so that nobody starts them by accident.

## Laying the bridge

1. Stop at the edge, facing the gap, as level as possible. The engine may be off, and the commander can do it without a driver.
2. Choose **Lay bridge**. The launcher unfolds the bridge in 60 seconds (setting).
3. The vehicle is held in place meanwhile. If it is moved by more than 1 m all the same, the launcher comes back.
4. When the bridge is down, the empty launcher folds in 12 seconds. You can drive off right away. Go backwards first: the blade passes through the bridge if you drive forward in the first seconds.

**Stop and stow launcher** stops the work and brings the bridge back.

The bridge is 20.7 m long and 4.2 m wide, so leave some length on both banks.

## Picking it up

1. Drive up to either end of the bridge, facing it, and stop.
2. Choose **Pick up bridge**. If you are not lined up, a message says how far to move and turn. Allowed are 0.5 m to the side, 0.75 m forward or back, and 6 degrees.
3. Wait until the bridge is stowed.

## Messages

| Message | What to do |
|---|---|
| Stop the vehicle first. | Stop |
| The launcher is broken and needs repair. | Repair the vehicle |
| Someone or something is in the way of the bridge. | Clear the area under and around the bridge |
| The vehicle leans too far to the side. | Stand on ground that leans less than 8 degrees |
| The ground in front of the vehicle is too uneven. | Try a few metres to the side |
| The ground between the banks is too high. | Something sticks out into the bridge. Choose another place |
| The far end finds no support, or the slope is too steep. | The gap is too wide, or the other bank is more than 12 degrees higher or lower |
| One end of the bridge would lie in deep water. | Both ends need ground or shallow water |

## Keys

**Lay, pick up or stop** does whatever fits the situation. Bind it under Options, Controls, Configure Addons, *kolmipilot's Joint Assault Bridge*. No key is set by default.

## Settings

Under Options, Addon Options. Both are global and are set by the server or the mission.

| Setting | Variable | Default |
|---|---|---|
| Laying time (s) | `kolmijab_bridge_layTime` | 60 |
| Stowing time of the empty launcher (s) | `kolmijab_bridge_stowTime` | 12 |

The real vehicle needs three to five minutes. Set 180 to 300 seconds for that.

## For mission makers

| Class | Object |
|---|---|
| `kolmijab_jab` | M1110 JAB, woodland |
| `kolmijab_jab_sand` | M1110 JAB, sand |
| `kolmijab_bridge` | Laid bridge, woodland |
| `kolmijab_bridge_sand` | Laid bridge, sand |

The paint can also be chosen in the vehicle's appearance in Eden, or by script:

```sqf
[_vehicle, ["Sand", 1]] call BIS_fnc_initVehicle; // or "Woodland"
```

A script can ask for the same steps as the menu. The checks and messages are the same, and the unit has to be the driver or the commander:

```sqf
["kolmijab_bridge_request", [_vehicle, driver _vehicle, "lay"]] call CBA_fnc_serverEvent; // "lay", "pickUp" or "stow"
```

| Variable of the vehicle | Meaning. Public, do not write |
|---|---|
| `kolmijab_bridge_loaded` | `false` while the vehicle carries no bridge |
| `kolmijab_bridge_motion` | `"lay"`, `"pickUp"`, `"stow"`, or `""` when nothing moves |

To send AI over the bridge, give the driver a path with `setDriveOnPath`.

## Known limits

- The bridge has been tested on a dedicated server with AI crews and with one player who joined a running mission, but not yet with several players at once.
- AI drives around the bridge and not over it, unless a script gives it a path.
- If the vehicle drives forward in the first seconds after laying, its blade passes through the bridge.
