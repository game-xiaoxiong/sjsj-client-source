package control
{
   import cfg.*;
   import control.load.*;
   import control.player.me.*;
   import control.skill.*;
   import data.*;
   import flash.display.*;
   import flash.events.*;
   import flash.system.*;
   import flash.utils.*;
   import net.protocol.fight.Send;
   import ui.base.XyTextButton;
   import ui.profile.*;
   import ui.shortcut.*;
   import utils.HashMap;
   import utils.fontStyleFormat.*;
   import utils.fontStyleFormat.data.*;
   
   public class SceneManager extends AbsSceneManager
   {
      
      public static const LAYER_UI:int = 8;
      
      public static const LAYER_ALERT:int = 9;
      
      public static const LAYER_TOP:int = 10;
      
      public var g_textCssList:FontStyleDataList;
      
      private var m_lastTime:Number = 0;
      
      private var m_counter:int;
      
      private var m_hasInitGameScene:Boolean = false;
      
      private var m_upLayerMap:Dictionary = new Dictionary(true);
      
      public function SceneManager()
      {
         super();
         tabEnabled = false;
         m_layer_background = new Sprite();
         m_layer_background.tabEnabled = false;
         addChild(m_layer_background);
         m_layer_floor = new Sprite();
         m_layer_floor.tabEnabled = false;
         m_layer_floor.mouseEnabled = false;
         m_layer_floor.mouseChildren = false;
         addChild(m_layer_floor);
         m_layer_awake_movie = new Sprite();
         m_layer_awake_movie.tabEnabled = false;
         m_layer_awake_movie.mouseEnabled = false;
         m_layer_awake_movie.mouseChildren = false;
         addChild(m_layer_awake_movie);
         m_layer_sprite = new Sprite();
         m_layer_sprite.tabEnabled = false;
         addChild(m_layer_sprite);
         this.m_layer_mainview = new Sprite();
         m_layer_mainview.tabEnabled = false;
         addChild(m_layer_mainview);
         this.m_layer_module = new Sprite();
         m_layer_module.tabEnabled = false;
         addChild(m_layer_module);
         m_layer_particle = new Sprite();
         m_layer_particle.tabEnabled = false;
         m_layer_particle.mouseEnabled = false;
         m_layer_particle.mouseChildren = false;
         addChild(m_layer_particle);
         m_layer_face = new Sprite();
         m_layer_face.tabEnabled = false;
         addChild(m_layer_face);
         m_layer_ui = new Sprite();
         m_layer_ui.mouseEnabled = false;
         m_layer_ui.tabEnabled = false;
         addChild(m_layer_ui);
         m_layer_alert = new Sprite();
         m_layer_alert.mouseEnabled = false;
         m_layer_alert.tabEnabled = false;
         addChild(m_layer_alert);
         m_layer_top = new Sprite();
         m_layer_top.mouseEnabled = false;
         m_layer_top.tabEnabled = false;
         addChild(m_layer_top);
         Global.g_Stage.addEventListener("enterFrame",onFrame);
         TweenControl.getInstance().addTween(SkillActControl.getInstance());
      }
      
      override public function initGameScene() : void
      {
         var _loc1_:XyTextButton = null;
         if(m_hasInitGameScene)
         {
            return;
         }
         g_textCssList = FontStyleReader.getFontList();
         m_lastTime = getTimer();
         ShortcutControl.getInstance().init();
         RegistControl.getInstance();
         if(GameData.g_loginType == 1)
         {
            _loc1_ = new XyTextButton();
            _loc1_.labelText = "注册";
            _loc1_.addEventListener("click",handlerRegist);
            this.addChild(_loc1_);
         }
         m_hasInitGameScene = true;
      }
      
      private function handlerRegist(param1:MouseEvent) : void
      {
         RegistControl.getInstance().showRegistPanel();
      }
      
      private function onFrame(param1:Event) : void
      {
         if(staticCFG.isStopRender)
         {
            return;
         }
         var _loc3_:Number = getTimer();
         var _loc2_:Number = _loc3_ - m_lastTime;
         m_lastTime = _loc3_;
         m_counter = m_counter + 1;
         TweenControl.getInstance().refresh(_loc2_);
         RenderControl.getInstance().refresh(_loc2_);
         ProxyLoadControl.getInstance().refresh(_loc2_);
         KeyControl.refresh(_loc2_);
         if(Global.g_Stage.focus == null)
         {
            IME.enabled = false;
         }
         if(GameData.me == null)
         {
            return;
         }
         if(5 * m_counter >= 100)
         {
            updateLayer();
            m_counter = 0;
         }
      }
      
      private function debugRefresh() : void
      {
         var _loc2_:MonsterData = null;
         if(staticCFG.debugMode != 1)
         {
            return;
         }
         var _loc1_:HashMap = GameData.g_monsterList.map;
         for each(_loc2_ in _loc1_.content)
         {
            if(_loc2_.m_isMove || _loc2_.curSkillID != 0)
            {
               Send.sendMonsterXY(_loc2_);
            }
         }
      }
      
      override public function showOnlyLoginLayers() : void
      {
         m_layer_background.visible = false;
         m_layer_floor.visible = false;
         m_layer_sprite.visible = false;
         m_layer_mainview.visible = false;
         m_layer_module.visible = false;
         m_layer_particle.visible = false;
         m_layer_face.visible = false;
         m_layer_ui.visible = true;
         m_layer_alert.visible = true;
         m_layer_top.visible = true;
      }
      
      override public function showAllLayers() : void
      {
         m_layer_background.visible = true;
         m_layer_floor.visible = true;
         m_layer_sprite.visible = true;
         m_layer_mainview.visible = true;
         m_layer_module.visible = true;
         m_layer_particle.visible = true;
         m_layer_face.visible = true;
         m_layer_ui.visible = true;
         m_layer_alert.visible = true;
         m_layer_top.visible = true;
      }
      
      override public function stopScene() : void
      {
         TweenControl.getInstance().stop();
         RenderControl.getInstance().stop();
         KeyMoveMeControl.getInstance().stop();
         SkillMeActControl.getInstance().stop();
      }
      
      override public function resumeScene() : void
      {
         TweenControl.getInstance().resume();
         RenderControl.getInstance().resume();
         KeyMoveMeControl.getInstance().resume();
         SkillMeActControl.getInstance().resume();
      }
      
      override public function slowDownScene() : void
      {
         TweenControl.getInstance().slowDown();
         RenderControl.getInstance().slowDown();
      }
      
      override public function normalSpeedScene() : void
      {
         TweenControl.getInstance().normalSpeed();
         RenderControl.getInstance().normalSpeed();
      }
      
      override public function addChildToScene(param1:DisplayObject, param2:int) : void
      {
         switch(param2 - 1)
         {
            case 0:
               m_layer_background.addChild(param1);
               break;
            case 1:
               m_layer_floor.addChild(param1);
               break;
            case 2:
               m_layer_sprite.addChild(param1);
               break;
            case 3:
               m_layer_mainview.addChild(param1);
               break;
            case 4:
               m_layer_module.addChild(param1);
               break;
            case 6:
               m_layer_face.addChild(param1);
               break;
            case 7:
               m_layer_ui.addChild(param1);
               break;
            case 8:
               m_layer_alert.addChild(param1);
               break;
            case 9:
               m_layer_top.addChild(param1);
               break;
            case 10:
               m_layer_awake_movie.addChild(param1);
         }
      }
      
      override public function addUpLayer(param1:DisplayObject) : void
      {
         m_upLayerMap[param1] = 1;
      }
      
      override public function clearUpLayer() : void
      {
         for(var _loc1_:Object in m_upLayerMap)
         {
            delete m_upLayerMap[_loc1_];
         }
      }
      
      override public function removeChildFromScene(param1:DisplayObject, param2:int) : void
      {
         if(m_upLayerMap[param1])
         {
            delete m_upLayerMap[param1];
         }
         switch(param2 - 1)
         {
            case 0:
               if(param1 != null && Boolean(m_layer_background.contains(param1)))
               {
                  m_layer_background.removeChild(param1);
               }
               break;
            case 1:
               if(param1 != null && Boolean(m_layer_floor.contains(param1)))
               {
                  m_layer_floor.removeChild(param1);
               }
               break;
            case 2:
               if(param1 != null && Boolean(m_layer_sprite.contains(param1)))
               {
                  m_layer_sprite.removeChild(param1);
               }
               break;
            case 3:
               if(param1 != null && Boolean(m_layer_mainview.contains(param1)))
               {
                  m_layer_mainview.removeChild(param1);
               }
               break;
            case 4:
               if(param1 != null && Boolean(m_layer_module.contains(param1)))
               {
                  m_layer_module.removeChild(param1);
               }
               break;
            case 6:
               if(param1 != null && Boolean(m_layer_face.contains(param1)))
               {
                  m_layer_face.removeChild(param1);
               }
               break;
            case 7:
               if(param1 != null && Boolean(m_layer_ui.contains(param1)))
               {
                  m_layer_ui.removeChild(param1);
               }
               break;
            case 8:
               if(param1 != null && Boolean(m_layer_alert.contains(param1)))
               {
                  m_layer_alert.removeChild(param1);
               }
               break;
            case 9:
               if(param1 != null && param1.parent == m_layer_top)
               {
                  m_layer_top.removeChild(param1);
               }
         }
      }
      
      override public function updateLayer() : void
      {
         var i:int;
         var spriteCnt:int;
         var temp:int;
         var spriteArr:Array = staticCFG.SpriteList;
         if(spriteArr.length <= 1)
         {
            return;
         }
         spriteArr.sort(function(param1:Object, param2:Object):int
         {
            var _loc4_:int = int(m_upLayerMap[param1] ? int(m_upLayerMap[param1]) : 0);
            var _loc3_:int = int(m_upLayerMap[param2] ? int(m_upLayerMap[param2]) : 0);
            if(_loc4_ != _loc3_)
            {
               return _loc3_ - _loc4_;
            }
            if(param1.y > param2.y)
            {
               return -1;
            }
            if(param1.y < param2.y)
            {
               return 1;
            }
            return 0;
         });
         i = 0;
         spriteCnt = spriteArr.length - 1;
         while(spriteCnt > -1 && i < spriteArr.length)
         {
            if(spriteArr[spriteCnt] && m_layer_sprite.contains(spriteArr[spriteCnt]))
            {
               temp = i;
               i = i + 1;
               m_layer_sprite.setChildIndex(spriteArr[spriteCnt],temp);
            }
            spriteCnt = spriteCnt - 1;
         }
      }
      
      override public function get layerSprite() : Sprite
      {
         return m_layer_sprite;
      }
      
      override public function get layerFloor() : Sprite
      {
         return m_layer_floor;
      }
      
      override public function get layerMainView() : Sprite
      {
         return m_layer_mainview;
      }
      
      override public function get layerModule() : Sprite
      {
         return m_layer_module;
      }
      
      override public function get layerUI() : Sprite
      {
         return m_layer_ui;
      }
      
      override public function get LayerAlert() : Sprite
      {
         return m_layer_alert;
      }
      
      override public function get LayerTop() : Sprite
      {
         return m_layer_top;
      }
      
      override public function setSceneSpeed(param1:int, param2:int, param3:int) : void
      {
         TweenControl.getInstance().slowDownAs(param1,param2,param3);
         RenderControl.getInstance().slowDownAs(param1,param2,param3);
      }
      
      override public function addSpriteFilter(param1:Array) : void
      {
         this.m_layer_sprite.filters = param1;
      }
      
      override public function addBackGroundFilter(param1:Array) : void
      {
         this.m_layer_background.filters = param1;
      }
      
      override public function normalStateScene() : void
      {
         m_layer_background.filters = null;
         this.m_layer_sprite.filters = null;
      }
   }
}

