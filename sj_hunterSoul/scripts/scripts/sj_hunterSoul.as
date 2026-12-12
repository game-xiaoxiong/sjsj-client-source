package
{
   import cfg.Global;
   import data.hunterSoul.HunterDataModel;
   import event.GameEvent;
   import event.LocalEvent;
   import module.ModuleWithProgressBar;
   import net.hunterSoul.HunterCallBack;
   import net.hunterSoul.HunterSend;
   import ui.hunterSoul.HunterLoading;
   import ui.hunterSoul.HunterPalace;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class sj_hunterSoul extends ModuleWithProgressBar
   {
      
      private static var m_instance:sj_hunterSoul;
      
      private var m_loadingView:HunterLoading;
      
      private var m_hunterViewList:Array;
      
      public function sj_hunterSoul()
      {
         super();
         if(m_instance)
         {
            throw Error("单例");
         }
      }
      
      public static function getInstance() : sj_hunterSoul
      {
         return m_instance;
      }
      
      override public function init() : void
      {
         m_instance = this;
         m_barType = 2;
         HunterCallBack.initRegesters();
         HunterSend.sendGetHunterRes();
         this.loadSwf("InstanceView");
      }
      
      override public function onloadingCompleted() : void
      {
         super.onloadingCompleted();
         this.m_hunterViewList = [];
         this.openPanel();
      }
      
      override public function openPanel() : void
      {
         super.openPanel();
         if(!m_isComplete)
         {
            return;
         }
         var _loc1_:int = int(HunterDataModel.getInstance().selectedPalaceID);
         var _loc2_:HunterPalace = this.m_hunterViewList[_loc1_];
         if(!_loc2_)
         {
            _loc2_ = new HunterPalace(_loc1_);
            this.m_hunterViewList[_loc1_] = _loc2_;
            switch(_loc1_)
            {
               case HunterDataModel.HUNTER_SOUL_FORBIDDEN:
               case HunterDataModel.HUNTER_SOUL_NORMAL:
            }
         }
         if(!_loc2_.isPopUp)
         {
            HunterSend.sendGetHunterRes();
            _loc2_.show();
            Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_OPEN_HUNTER_SOUL));
         }
      }
      
      override public function closePanel() : void
      {
         var _loc1_:HunterPalace = null;
         super.closePanel();
         if(!m_isComplete)
         {
            return;
         }
         for each(_loc1_ in this.m_hunterViewList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.hide();
               if(_loc1_.palaceType == HunterDataModel.HUNTER_SOUL_NORMAL)
               {
                  Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_CLOSE_HUNTER_SOUL));
               }
            }
         }
      }
      
      public function selectSoul(param1:int) : void
      {
         var _loc2_:HunterPalace = null;
         if(param1 == 80019)
         {
            return;
         }
         for each(_loc2_ in this.m_hunterViewList)
         {
            if(_loc2_.isPopUp)
            {
               _loc2_.selSoulByServer(param1);
            }
         }
      }
      
      public function resetHunterRes() : void
      {
         var _loc1_:HunterPalace = null;
         for each(_loc1_ in this.m_hunterViewList)
         {
            if(_loc1_.isPopUp)
            {
               _loc1_.updateOtherAvatar();
               _loc1_.updateGrid();
            }
         }
      }
      
      public function openLoadingPanel() : void
      {
         if(!m_isComplete)
         {
            return;
         }
         if(!this.m_loadingView)
         {
            this.m_loadingView = new HunterLoading();
         }
         this.m_loadingView.open();
      }
      
      public function requestBottle(param1:Array) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.DRIG_BOTTLE_OPEN,param1));
      }
   }
}

