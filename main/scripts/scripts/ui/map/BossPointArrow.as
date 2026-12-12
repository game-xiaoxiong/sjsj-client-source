package ui.map
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.pass.PassControl;
   import control.player.RoleMonsterControl;
   import control.skill.HitTestCampManage;
   import data.map.TransportData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class BossPointArrow extends Sprite
   {
      
      private static var m_bossArrow:BossPointArrow;
      
      public var m_arrow:MovieClip;
      
      private var m_arrowBitmap:Bitmap;
      
      private var m_goBitmap:Bitmap;
      
      public var m_mapID:int = 0;
      
      private var pointArr:Dictionary;
      
      private var m_isShow:Boolean = true;
      
      private var m_showArr:Array;
      
      private var m_isOpenBossArrow:Boolean = false;
      
      public var m_showArrow:Boolean = true;
      
      private var m_storyShowArrow:Boolean = true;
      
      public function BossPointArrow()
      {
         super();
         this.init();
         Global.g_LocalEvents.addEventListener("DREAM_PASS",this.destroy);
      }
      
      public static function getBossPointArrow() : BossPointArrow
      {
         if(!m_bossArrow)
         {
            m_bossArrow = new BossPointArrow();
         }
         return m_bossArrow;
      }
      
      private function init() : void
      {
         this.m_arrow = Global.g_ResourcesManager.getResForDisObj("SJ_Dream_Arrow") as MovieClip;
         (this.m_arrow["fla_mcArrowLeft"] as MovieClip).gotoAndStop(1);
         (this.m_arrow["fla_mcArrowRight"] as MovieClip).gotoAndStop(1);
         this.m_arrow.x = 700;
         this.m_arrow.y = 300;
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      public function getNextMapId() : int
      {
         var _loc2_:Array = PassControl.getInstance().cachePassData.sceneIds;
         var _loc1_:int = PassControl.getInstance().follow.indexSubScene;
         if(_loc1_ >= _loc2_.length)
         {
            return 0;
         }
         return _loc2_[_loc1_];
      }
      
      public function get switchPoint() : TransportData
      {
         this.pointArr = MapTransportControl.getInstance().m_transportDatas;
         if(pointArr == null)
         {
            return null;
         }
         var _loc1_:int = getNextMapId();
         if(_loc1_ == 0)
         {
            return null;
         }
         return pointArr[_loc1_];
      }
      
      public function isStart() : void
      {
         this.start();
      }
      
      public function start() : void
      {
         if(staticCFG.GameArea == 2 && RoleMonsterControl.getInstance().allMonsterBeKilled() && m_showArrow)
         {
            if(MapControl.getInstance().mapData.type == 1)
            {
               return;
            }
            if(MapControl.getInstance().mapData.isTDInstance && !PassControl.getInstance().showBossArrow)
            {
               return;
            }
            if(MapTransportControl.getInstance().enableSwitch == false)
            {
               return;
            }
            setArrowsPoint(MapControl.getInstance().mapData.arrowsPoint);
            this.m_isShow = true;
            if(LoadingConf.g_isMobile)
            {
               Global.g_SceneManager.addChildToScene(this.m_arrow,7);
            }
            else
            {
               Global.g_SceneManager.addChildToScene(this.m_arrow,8);
            }
         }
      }
      
      private function setArrowsPoint(param1:String) : void
      {
         switch(param1)
         {
            case "left":
               (this.m_arrow["fla_mcArrowLeft"] as MovieClip).visible = true;
               (this.m_arrow["fla_mcArrowLeft"] as MovieClip).gotoAndPlay(1);
               (this.m_arrow["fla_mcArrowRight"] as MovieClip).visible = false;
               (this.m_arrow["fla_mcArrowRight"] as MovieClip).gotoAndStop(1);
               this.m_arrow.x = 0;
               this.m_arrow.y = 300;
               break;
            case "bottom":
            case "top":
            case "right":
            default:
               (this.m_arrow["fla_mcArrowLeft"] as MovieClip).visible = false;
               (this.m_arrow["fla_mcArrowLeft"] as MovieClip).gotoAndStop(1);
               (this.m_arrow["fla_mcArrowRight"] as MovieClip).visible = true;
               (this.m_arrow["fla_mcArrowRight"] as MovieClip).gotoAndPlay(1);
               this.m_arrow.x = 700;
               this.m_arrow.y = 300;
         }
      }
      
      public function checkArrow() : void
      {
         this.destroy();
         if(HitTestCampManage.isShowTransport())
         {
            return;
         }
         if(!m_showArrow)
         {
            return;
         }
         if(MapControl.getInstance().mapData && MapControl.getInstance().mapData.type == 3)
         {
            return;
         }
         if(staticCFG.currentFightArea == 1)
         {
            return;
         }
         this.start();
      }
      
      public function set storyShowArrow(param1:Boolean) : void
      {
         this.m_storyShowArrow = param1;
         this.m_arrow.visible = param1;
      }
      
      public function get complete() : Boolean
      {
         return true;
      }
      
      public function destroy(param1:Event = null) : void
      {
         if(this.m_arrow && this.m_arrow.parent)
         {
            this.m_isShow = true;
            this.m_showArr = [];
            (this.m_arrow["fla_mcArrowLeft"] as MovieClip).gotoAndStop(1);
            (this.m_arrow["fla_mcArrowRight"] as MovieClip).gotoAndStop(1);
            this.m_arrow.parent.removeChild(this.m_arrow);
         }
      }
      
      public function checkShowArrow() : Boolean
      {
         return this.m_arrow && this.m_arrow.parent;
      }
      
      public function closeBossArrowShow() : void
      {
         this.m_isOpenBossArrow = true;
      }
      
      public function openBossArrowShow() : void
      {
         this.m_isOpenBossArrow = false;
      }
   }
}

