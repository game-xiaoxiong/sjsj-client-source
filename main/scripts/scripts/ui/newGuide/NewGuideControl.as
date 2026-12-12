package ui.newGuide
{
   import cfg.Global;
   import control.data.DataActionControl;
   import control.map.astar.FindPathControl;
   import data.ActionData;
   import data.GameData;
   import data.MonsterData;
   import data.ServerList;
   import data.baseData.RolePosData;
   import event.LocalEvent;
   import flash.display.Sprite;
   import flash.events.Event;
   import func.mission.MissionModule;
   import module.ModuleWithProgressBar;
   import ui.mainUI.MainUIContorl;
   import ui.newGuide.panel.GuidePassTalk;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewGuideControl extends ModuleWithProgressBar
   {
      
      public static const FUNC_ACHIEVEMENT:int = 1;
      
      public static const FUNC_BACKPACK:int = 2;
      
      public static const FUNC_GM:int = 3;
      
      public static const FUNC_END:int = 3;
      
      private static var g_instance:NewGuideControl;
      
      public static const PRE_LOAD_SOUL_ARR:Array = [10016,10039,10070];
      
      private var m_currentGuide:OneGuide;
      
      private var m_functionEnableArr:Array;
      
      private var m_myGuide:OneGuide;
      
      private var m_data:OneGuideData;
      
      private var m_currentIndex:int;
      
      private var m_passTalk:GuidePassTalk;
      
      public var autoWalk:Boolean;
      
      public var useShortcutKey:Boolean;
      
      private var m_mask:Sprite;
      
      private var m_bitmapLoaded:Boolean;
      
      public function NewGuideControl()
      {
         super();
         if(g_instance)
         {
            throw new Error("NewGuideControl 是 单例");
         }
         this.initGuide();
      }
      
      public static function getInstance() : NewGuideControl
      {
         if(!g_instance)
         {
            g_instance = new NewGuideControl();
         }
         return g_instance;
      }
      
      public function checkInNewGuide() : Boolean
      {
         if(this.m_myGuide && this.m_myGuide.getGuideData())
         {
            return true;
         }
         return false;
      }
      
      public function checkIsNewPlayer(param1:int = 13) : Boolean
      {
         if(isInGuide() || GameData.me.maxSoulLevel < param1)
         {
            return true;
         }
         return false;
      }
      
      public function walkCompleteContinueGuide() : void
      {
         useShortcutKey = true;
         if(this.m_myGuide && this.m_myGuide.getGuideData())
         {
            this.autoWalk = false;
            this.m_myGuide.continueGuide();
         }
         else
         {
            continueDoTask(true);
         }
      }
      
      public function continueDoTask(param1:Boolean = false) : void
      {
         this.autoWalk = false;
         if(this.m_mask && this.m_mask.parent)
         {
            this.m_mask.parent.removeChild(this.m_mask);
            this.m_mask = null;
         }
         if(param1)
         {
            MissionModule.getInstance().missionJumpModuleCompleteWalk();
         }
      }
      
      public function autoWalkTask(param1:int) : void
      {
         var _loc3_:MonsterData = null;
         var _loc2_:RolePosData = null;
         if(!this.autoWalk)
         {
            _loc3_ = GameData.g_monsterList.getMonsterByType(param1);
            if(_loc3_)
            {
               _loc2_ = new RolePosData();
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
               GameData.me.desPos = _loc2_;
               m_mask = new Sprite();
               m_mask.graphics.beginFill(0,0.5);
               m_mask.graphics.drawRect(0,0,1000,560);
               m_mask.graphics.endFill();
               MainUIContorl.getInstance().mainUIView.addGuideMask(m_mask);
               this.autoWalk = true;
               GameData.me.findPath = FindPathControl.getInstance().findPath(_loc3_.x,_loc3_.y);
            }
         }
      }
      
      public function startLoading() : void
      {
         this.loadSwf("DialogPanel",false);
         this.loadSwf("GuideAnimation",false);
         this.loadSwf("SoulSelectPanel",true);
         trace("开始加载新手指引美术资源");
      }
      
      private function loadAllBitmap() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:ActionData = null;
         for each(_loc2_ in PRE_LOAD_SOUL_ARR)
         {
            _loc3_ = DataActionControl.getInstance().getAllPlayerActionData("ACT_body",_loc2_,0,-1);
            for each(_loc1_ in _loc3_)
            {
               this.loadBitmap(_loc1_.m_cName,false);
            }
         }
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         this.startGuide();
         if(!m_bitmapLoaded)
         {
            m_bitmapLoaded = true;
            m_isLoading = false;
            m_barType = 0;
            this.loadAllBitmap();
         }
      }
      
      public function isInGuide() : Boolean
      {
         if(m_data)
         {
            return true;
         }
         return false;
      }
      
      private function initGuide() : void
      {
         m_functionEnableArr = [];
         var _loc1_:int = int(GameData.me.guideStep);
         m_data = NewGuideDataControl.getInstance().getClosestGuideData(_loc1_);
         if(!m_data)
         {
            trace("没有新手引导了！");
            return;
         }
         this.startLoading();
         trace("新手从第[",m_currentIndex,"]步开始");
      }
      
      private function startGuide() : void
      {
         m_myGuide = new OneGuide();
         m_myGuide.addEventListener("complete",onOneGuideComplete);
         m_currentIndex = m_data.index;
         m_myGuide.resetData(m_data);
      }
      
      private function onOneGuideComplete(param1:Event) : void
      {
         var _loc2_:Array = null;
         if(this.m_data.nextStep == 0)
         {
            this.m_currentIndex++;
         }
         else
         {
            this.m_currentIndex = this.m_data.nextStep;
         }
         trace("新手指引正常移动到第[",m_currentIndex,"]步");
         if(CommonUtils.getServerDesc() != "")
         {
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "oldName":GameData.me.oldName,
               "server":CommonUtils.getServerDesc(),
               "guideStep":m_currentIndex,
               "createTime":CommonUtils.getChangeTimeFormat(GameData.g_createTime,3)
            });
            ReportLogUtils.send(_loc2_,"guideStepReport");
         }
         m_data = NewGuideDataControl.getInstance().getGuideData(this.m_currentIndex);
         if(!m_data)
         {
            this.m_myGuide.resetData(null);
            this.m_myGuide.removeEventListener("complete",onOneGuideComplete);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("NEW_GUIDE_OVER"));
         }
         else
         {
            this.m_myGuide.resetData(m_data);
         }
      }
      
      public function jumpTo(param1:int) : void
      {
         trace("新手指引跳转到第[",param1,"]步");
         this.m_currentIndex = param1;
         m_data = NewGuideDataControl.getInstance().getGuideData(this.m_currentIndex);
         if(!this.m_isComplete)
         {
            this.startLoading();
         }
         if(!m_data)
         {
            this.m_myGuide.resetData(null);
            this.m_myGuide.removeEventListener("complete",onOneGuideComplete);
         }
         else
         {
            this.m_myGuide.resetData(m_data);
         }
      }
      
      public function showPassTalk(param1:String, param2:String, param3:String, param4:String, param5:int, param6:int, param7:int) : void
      {
         if(!this.m_isComplete)
         {
            throw new Error("在没有loading完的情况下showPassTalk!");
         }
         if(!m_passTalk)
         {
            m_passTalk = new GuidePassTalk();
         }
         m_passTalk.show();
         m_passTalk.setPassText(param1,param2,param3,param4,param5,param6);
         m_passTalk.setLastTime(param7);
      }
   }
}

