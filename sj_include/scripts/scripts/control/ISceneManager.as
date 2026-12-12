package control
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public interface ISceneManager
   {
      
      function initGameScene() : void;
      
      function showOnlyLoginLayers() : void;
      
      function showAllLayers() : void;
      
      function stopScene() : void;
      
      function resumeScene() : void;
      
      function slowDownScene() : void;
      
      function normalSpeedScene() : void;
      
      function addChildToScene(param1:DisplayObject, param2:int) : void;
      
      function removeChildFromScene(param1:DisplayObject, param2:int) : void;
      
      function updateLayer() : void;
      
      function get layerSprite() : Sprite;
      
      function get layerFloor() : Sprite;
      
      function get layerModule() : Sprite;
      
      function get layerUI() : Sprite;
      
      function get LayerAlert() : Sprite;
      
      function get LayerTop() : Sprite;
      
      function set mouseChildren(param1:Boolean) : void;
      
      function get mouseChildren() : Boolean;
      
      function set mouseEnabled(param1:Boolean) : void;
      
      function get mouseEnabled() : Boolean;
   }
}

