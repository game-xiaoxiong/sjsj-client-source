package func.unifyTask
{
   import cfg.Global;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import net.protocol.unifyTask.Send;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.F_window;
   
   public class UnifyRecoverPanel extends F_window
   {
      
      private const BUTTON_COUNT:int = 1;
      
      private var m_recoverArr:Array;
      
      private var m_grid:F_absGrid;
      
      private var m_rewardHint:SimpleButton;
      
      private var m_mcRewardGot:MovieClip;
      
      public function UnifyRecoverPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["UnifyActivity"];
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_Unify_Recover_Mc") as MovieClip;
         m_grid = new F_absGrid(0,m_mainView["fla_mcReward"]);
         var _loc2_:PropBaseData = GameData.g_propList.getProp(12055);
         m_grid.addOrUpdateIcon(_loc2_);
         m_rewardHint = m_mainView["fla_mcRewardHint"] as SimpleButton;
         m_mcRewardGot = m_mainView["fla_mcRewardGot"] as MovieClip;
         m_recoverArr = [];
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            m_recoverArr.push(m_mainView["fla_mcRecovered" + _loc1_]);
            _loc1_++;
         }
         super.createChildren();
         this.addInit();
         this.refresh();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.addInit();
         this.refresh();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         this.removeInit();
      }
      
      private function addInit() : void
      {
         m_rewardHint.addEventListener("click",onReward);
      }
      
      private function removeInit() : void
      {
         m_rewardHint.removeEventListener("click",onReward);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!m_loadCompleted)
         {
            return;
         }
         var _loc3_:Array = UnifyTaskModule.getInstance().getRecoverList();
         _loc2_ = 0;
         while(_loc2_ < _loc3_.length)
         {
            if(_loc3_[_loc2_] == 1)
            {
               _loc1_++;
               m_recoverArr[_loc2_].visible = true;
            }
            else
            {
               m_recoverArr[_loc2_].visible = false;
            }
            _loc2_++;
         }
         if(_loc1_ == 1)
         {
            if(UnifyTaskModule.getInstance().recoverReward != 1)
            {
               m_rewardHint.visible = true;
               m_mcRewardGot.visible = false;
            }
            else
            {
               m_rewardHint.visible = false;
               m_mcRewardGot.visible = true;
            }
         }
         else
         {
            m_rewardHint.visible = false;
            m_mcRewardGot.visible = false;
         }
      }
      
      override public function windowClose() : void
      {
         Send.requestRecoverReward();
         super.windowClose();
      }
      
      private function onReward(param1:MouseEvent) : void
      {
         Send.requestRecoverReward();
      }
   }
}

