package control
{
   import cfg.staticCFG;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   
   public class AbsSceneManager extends Sprite implements ISceneManager
   {
      
      public static const LAYER_BACKGROUND:int = 1;
      
      public static const LAYER_FLOOR:int = 2;
      
      public static const LAYER_AWAKE_MOVIE:int = 11;
      
      public static const LAYER_SPRITE:int = 3;
      
      public static const LAYER_MAINVIEW:int = 4;
      
      public static const LAYER_MODULE:int = 5;
      
      public static const LAYER_PARTICLE:int = 6;
      
      public static const LAYER_FACE:int = 7;
      
      public static const LAYER_UI:int = 8;
      
      public static const LAYER_ALERT:int = 9;
      
      public static const LAYER_TOP:int = 10;
      
      public var m_layer_background:Sprite;
      
      public var m_layer_floor:Sprite;
      
      public var m_layer_awake_movie:Sprite;
      
      public var m_layer_sprite:Sprite;
      
      public var m_layer_mainview:Sprite;
      
      public var m_layer_module:Sprite;
      
      public var m_layer_particle:Sprite;
      
      public var m_layer_face:Sprite;
      
      public var m_layer_ui:Sprite;
      
      public var m_layer_alert:Sprite;
      
      public var m_layer_top:Sprite;
      
      public function AbsSceneManager()
      {
         super();
      }
      
      public function initGameScene() : void
      {
      }
      
      public function showOnlyLoginLayers() : void
      {
      }
      
      public function hideScene() : void
      {
         this.m_layer_background.visible = false;
         this.m_layer_sprite.visible = false;
         this.m_layer_floor.visible = false;
         this.m_layer_awake_movie.visible = false;
         this.m_layer_particle.visible = false;
      }
      
      public function showScene() : void
      {
         this.m_layer_background.visible = true;
         this.m_layer_sprite.visible = true;
         this.m_layer_floor.visible = true;
         this.m_layer_awake_movie.visible = true;
         this.m_layer_particle.visible = true;
      }
      
      public function showAllLayers() : void
      {
      }
      
      public function stopScene() : void
      {
      }
      
      public function resumeScene() : void
      {
      }
      
      public function slowDownScene() : void
      {
      }
      
      public function normalSpeedScene() : void
      {
      }
      
      public function addChildToScene(param1:DisplayObject, param2:int) : void
      {
      }
      
      public function addUpLayer(param1:DisplayObject) : void
      {
      }
      
      public function clearUpLayer() : void
      {
      }
      
      public function removeChildFromScene(param1:DisplayObject, param2:int) : void
      {
      }
      
      public function updateLayer() : void
      {
      }
      
      public function get layerMainView() : Sprite
      {
         return this.m_layer_mainview;
      }
      
      public function get layerModule() : Sprite
      {
         return this.m_layer_module;
      }
      
      public function get layerSprite() : Sprite
      {
         return this.m_layer_sprite;
      }
      
      public function get layerFloor() : Sprite
      {
         return this.m_layer_floor;
      }
      
      public function get layerAwakeMovie() : Sprite
      {
         return this.m_layer_awake_movie;
      }
      
      public function get layerUI() : Sprite
      {
         return this.m_layer_ui;
      }
      
      public function get LayerAlert() : Sprite
      {
         return this.m_layer_alert;
      }
      
      public function get LayerTop() : Sprite
      {
         return this.m_layer_top;
      }
      
      public function getLayer(param1:int) : Sprite
      {
         switch(param1)
         {
            case AbsSceneManager.LAYER_BACKGROUND:
               return this.m_layer_background;
            case AbsSceneManager.LAYER_SPRITE:
               return this.m_layer_sprite;
            case AbsSceneManager.LAYER_MAINVIEW:
               return this.m_layer_mainview;
            case AbsSceneManager.LAYER_MODULE:
               return this.m_layer_module;
            case AbsSceneManager.LAYER_FACE:
               return this.m_layer_face;
            case AbsSceneManager.LAYER_UI:
               return this.m_layer_ui;
            case AbsSceneManager.LAYER_FLOOR:
               return this.m_layer_floor;
            case AbsSceneManager.LAYER_ALERT:
               return this.m_layer_alert;
            case AbsSceneManager.LAYER_TOP:
               return this.m_layer_top;
            case AbsSceneManager.LAYER_AWAKE_MOVIE:
               return this.m_layer_awake_movie;
            default:
               throw new Error("试图获取不存在的layer[" + param1 + "]");
         }
      }
      
      public function setSceneSpeed(param1:int, param2:int, param3:int) : void
      {
      }
      
      public function addSpriteFilter(param1:Array) : void
      {
      }
      
      public function addBackGroundFilter(param1:Array) : void
      {
      }
      
      public function normalStateScene() : void
      {
      }
      
      public function getStoryLayer() : Sprite
      {
         if(staticCFG.currentFightArea == staticCFG.NULL_MODE)
         {
            return this.m_layer_ui;
         }
         return this.m_layer_sprite;
      }
   }
}

