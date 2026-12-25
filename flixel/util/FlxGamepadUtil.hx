package flixel.util;

import openfl.ui.GameInput;
import openfl.ui.GameInputDevice;
import lime.ui.Gamepad;
import lime.ui.GamepadButton;
import flixel.input.gamepad.FlxGamepadInputID;
import flixel.input.gamepad.FlxGamepad;

/**
 * Helping util for gamepad inputs.
 * 
 * Author: EliteMasterEric
 * Rewrited: VioletCrystal
 */
@:access(flixel.input.gamepad.FlxGamepad)
@:access(flixel.input.gamepad.FlxGamepadManager)
@:access(openfl.ui.GameInputDevice)
@:access(openfl.ui.GameInput)
class FlxGamepadUtil {
    /**
     * Returning gamepad's button id, from lime gamepad button
     * @param gamepad Gamepad for returning id
     * @param button Lime gamepad button for returning id
     * @return Button ID
     */
    public static function getInputID(gamepad:FlxGamepad, button:GamepadButton):FlxGamepadInputID
    {
        final _offset:Int = #if FLX_GAMEINPUT_API 6 #else 0 #end;
        
        var result:FlxGamepadInputID = gamepad.mapping.getID(button + _offset);
        if (result == NONE) return NONE;
        return result;
    }

    /**
     * Returning lime's gamepad from flixel's gamepad
     * @param input Gamepad for returning.
     * @return if `FLX_GAMEINPUT_API` is allowed, it cannot be null (maybe), or else is null.
     */
    public static function getLimeGamepad(input:FlxGamepad):Null<Gamepad>
    {
        #if FLX_GAMEINPUT_API
        return input._device.__gamepad;
        #else
        return null;
        #end
    }

    /**
     * Something like `getLimeGamepad` but reverse.
     * @param gamepad lime's gamepad for returning.
     * @return Flixel's gamepad
     */
    public static function getFlxGamepadByLimeGamepad(gamepad:Gamepad):FlxGamepad
    {
        var gameInputDevice:GameInputDevice = GameInput.__getDevice(gamepad);
        var gamepadIndex:Int = FlxG.gamepads.findGamepadIndex(gameInputDevice);
        return FlxG.gamepads.getByID(gamepadIndex);
    }
}