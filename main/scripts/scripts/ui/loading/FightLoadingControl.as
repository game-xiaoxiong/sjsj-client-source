package ui.loading
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataActionControl;
   import control.load.IProxyMsg;
   import control.load.IResetResourceWithProgress;
   import data.ActionData;
   import data.loading.LoadingDataModel;
   import event.GameEvent;
   import flash.events.EventDispatcher;
   import ui.loading.base.CompeteLoadingView;
   import ui.loading.base.FightLoadingView;
   import ui.uiLoad.ModuleLoadControl;
   
   public class FightLoadingControl extends EventDispatcher implements ITween, IResetResourceWithProgress, IFightLoading
   {
      
      private static var m_redNumArr:Array;
      
      private static var m_blueNumArr:Array;
      
      private static var m_goldNumArr:Array;
      
      public static const GOLD_NUM_WIDTH:int = 23;
      
      public static const GOLD_NUM_HEIGHT:int = 27;
      
      private static var m_instance:FightLoadingControl;
      
      private static var m_fightResList:Array;
      
      private static var m_bitmapRes:Array;
      
      private var m_callBack:Function;
      
      private var m_length:int;
      
      private var m_currTime:int;
      
      private var m_progress:Number;
      
      private var m_loadingCompleted:Boolean;
      
      private var m_view:FightLoadingView;
      
      private var m_competeLoadingView:CompeteLoadingView;
      
      private var m_type:int = 0;
      
      private var m_barAlpha:Number;
      
      private var m_isWaitting:Boolean;
      
      private var m_hasLoadedArr:Array;
      
      private var m_showLoading:Boolean;
      
      public function FightLoadingControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function get RED_NUM_ARR() : Array
      {
         var _loc1_:int = 0;
         if(!m_redNumArr)
         {
            m_redNumArr = [];
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               m_redNumArr[_loc1_.toString()] = "NewInterface_RedNum" + _loc1_ + "_Png";
               _loc1_++;
            }
         }
         return m_redNumArr;
      }
      
      public static function get BLUE_NUM_ARR() : Array
      {
         var _loc1_:int = 0;
         if(!m_blueNumArr)
         {
            m_blueNumArr = [];
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               m_blueNumArr[_loc1_.toString()] = "NewInterface_BlueNum" + _loc1_ + "_Png";
               _loc1_++;
            }
         }
         return m_blueNumArr;
      }
      
      public static function get GOLD_NUM_ARR() : Array
      {
         var _loc1_:int = 0;
         if(!m_goldNumArr)
         {
            m_goldNumArr = [];
            _loc1_ = 0;
            while(_loc1_ < 10)
            {
               m_goldNumArr[_loc1_.toString()] = "NewInterface_GoldNum" + _loc1_ + "_Png";
               _loc1_++;
            }
         }
         m_goldNumArr["+"] = "NewInterface_GoldNum+_Png";
         return m_goldNumArr;
      }
      
      public static function getInstance() : FightLoadingControl
      {
         if(!m_instance)
         {
            m_instance = new FightLoadingControl();
         }
         return m_instance;
      }
      
      private function init() : void
      {
         m_fightResList = ["RewardPanel","EvaluatePanel","TeamEvaluatePanel","PrepareFightEvaluateRes","AlivePanel","PassLoading_Res","OrbmentGained","MoCaoCao"];
         m_bitmapRes = [];
         m_hasLoadedArr = [];
         m_view = new FightLoadingView();
         m_competeLoadingView = new CompeteLoadingView();
      }
      
      public function pusRes(param1:String) : void
      {
         m_fightResList.push(param1);
      }
      
      public function pushBitmapRes(param1:String) : void
      {
         m_bitmapRes.push(param1);
      }
      
      public function pushBodyRes(param1:int) : void
      {
         var _loc2_:ActionData = null;
         if(m_hasLoadedArr[param1])
         {
            return;
         }
         m_hasLoadedArr[param1] = true;
         var _loc3_:Array = DataActionControl.getInstance().getAllPlayerActionData("ACT_body",param1,0,-1);
         for each(_loc2_ in _loc3_)
         {
            this.pushBitmapRes(_loc2_.m_cName);
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_currTime = param1 + m_currTime;
         if(m_currTime > m_progress * 10 && m_loadingCompleted == false)
         {
            m_currTime = m_progress * 10;
         }
         if(m_currTime < 1000)
         {
            if(m_type == 0)
            {
               m_view.onProgress(m_currTime);
            }
            else if(m_type == 2)
            {
               m_competeLoadingView.onProgress(m_currTime);
            }
            else
            {
               ModuleLoadControl.getInstance().onProgress(m_currTime / 1000,this);
            }
            return;
         }
         if(m_type == 0)
         {
            m_view.onProgress(1000);
         }
         else if(m_type == 2)
         {
            m_competeLoadingView.onProgress(1000);
         }
         else
         {
            ModuleLoadControl.getInstance().onProgress(1,this);
         }
         m_loadingCompleted = true;
         if(m_isWaitting)
         {
            m_currTime = 1000;
            return;
         }
         if(m_currTime >= 2000)
         {
            m_barAlpha -= 0.1;
            switch(m_type)
            {
               case 0:
                  m_view.alpha = m_barAlpha;
                  break;
               case 1:
                  ModuleLoadControl.getInstance().alpha = m_barAlpha;
                  break;
               case 2:
                  m_competeLoadingView.alpha = 0;
            }
         }
         if(m_barAlpha <= 0.1)
         {
            m_barAlpha = 1;
            switch(m_type)
            {
               case 0:
                  m_view.alpha = 0.1;
                  break;
               case 2:
                  m_competeLoadingView.alpha = 0;
            }
            closePanel();
         }
      }
      
      public function onProgress(param1:Number) : void
      {
         m_progress = (m_length - m_fightResList.length - m_bitmapRes.length + param1) * 100 / m_length;
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(m_fightResList.length == 0 && m_bitmapRes.length == 0)
         {
            onCompleted();
         }
         else if(m_bitmapRes.length > 0)
         {
            Global.g_ResourcesManager.loadingBitmap(m_bitmapRes.pop(),this);
         }
         else
         {
            Global.g_ResourcesManager.loadingSwf(m_fightResList.pop(),this);
         }
      }
      
      public function start(param1:Function, param2:Boolean = false) : void
      {
         m_callBack = param1;
         m_length = m_fightResList.length + m_bitmapRes.length;
         m_loadingCompleted = false;
         m_showLoading = true;
         m_currTime = 0;
         m_barAlpha = 1;
         m_isWaitting = param2;
         if(m_type == 1)
         {
            ModuleLoadControl.getInstance().alpha = m_barAlpha;
            ModuleLoadControl.getInstance().target = this;
         }
         if(!m_view.isPopUp && m_type == 0)
         {
            m_view.isPopUp = true;
            m_view.alpha = m_barAlpha;
            m_view.start();
            Global.g_SceneManager.addChildToScene(m_view,9);
         }
         if(!m_competeLoadingView.isPopUp && m_type == 2)
         {
            m_competeLoadingView.isPopUp = true;
            m_competeLoadingView.alpha = m_barAlpha;
            m_competeLoadingView.start();
            Global.g_SceneManager.addChildToScene(m_competeLoadingView,9);
         }
         if(m_length == 0)
         {
            onCompleted();
         }
         else if(m_bitmapRes.length > 0)
         {
            Global.g_ResourcesManager.loadingBitmap(m_bitmapRes.pop(),this);
         }
         else
         {
            Global.g_ResourcesManager.loadingSwf(m_fightResList.pop(),this);
         }
         TweenControl.getInstance().addTween(this);
      }
      
      public function setSceneName(param1:String) : void
      {
         this.m_competeLoadingView.setSceneName(param1);
      }
      
      public function setCompeteLoadingEnding(param1:int) : void
      {
         this.m_competeLoadingView.setEnding(param1);
      }
      
      public function setCompeteLoadingEnemyProgress(param1:int) : void
      {
         if(this.m_competeLoadingView.isPopUp)
         {
            this.m_competeLoadingView.setEnemy(param1);
         }
         if(this.m_view.isPopUp)
         {
            this.m_view.setEnemy(param1);
         }
      }
      
      public function closeMe() : void
      {
         m_isWaitting = false;
      }
      
      private function closePanel() : void
      {
         if(m_view.isPopUp)
         {
            m_view.isPopUp = false;
            Global.g_SceneManager.removeChildFromScene(m_view,9);
            m_view.alpha = 1;
            LoadingDataModel.getInstance().clearSlotList();
         }
         if(m_competeLoadingView.isPopUp)
         {
            m_competeLoadingView.isPopUp = false;
            Global.g_SceneManager.removeChildFromScene(m_competeLoadingView,9);
            m_competeLoadingView.alpha = 1;
            m_competeLoadingView.stop();
         }
         if(m_type != 0)
         {
            ModuleLoadControl.getInstance().onComplete(this);
            ModuleLoadControl.getInstance().alpha = 1;
            m_type = 0;
         }
         m_showLoading = false;
         TweenControl.getInstance().removeTween(this);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("NEW_GUIDE_FIGHT_LOADING_CLOSE"));
      }
      
      private function onCompleted() : void
      {
         if(m_callBack != null)
         {
            m_callBack();
         }
         m_progress = 100;
         m_callBack = null;
      }
      
      public function get type() : int
      {
         return m_type;
      }
      
      public function set type(param1:int) : void
      {
         m_type = param1;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function checkLoadingComplete() : Boolean
      {
         if(m_view && m_view.isPopUp)
         {
            return false;
         }
         if(m_competeLoadingView && m_competeLoadingView.isPopUp)
         {
            return false;
         }
         return true;
      }
      
      public function destroy() : void
      {
      }
   }
}

