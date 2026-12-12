package newFunc.fairRace
{
   import cfg.Global;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import wx.core.UIComponent;
   
   public class FairRaceChangelPanel extends CommonSubUI
   {
      
      private var m_btnClose:SimpleButton;
      
      private var m_btnChange:SimpleButton;
      
      private var m_slotVec:Vector.<FairRaceChangelSoulGrid>;
      
      public function FairRaceChangelPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         param1 = Global.g_ResourcesManager.getResForDisObj("SJ_FairCompetition_AdjustPanel") as MovieClip;
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:FairRaceChangelSoulGrid = null;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_btnClose = m_content["fla_btnClose"];
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_btnChange = m_content["fla_btnChange"];
         m_btnChange.addEventListener("click",onBtnChangeClicked);
         m_slotVec = new Vector.<FairRaceChangelSoulGrid>();
         _loc3_ = 1;
         while(_loc3_ <= 4)
         {
            _loc2_ = "fla_mcSoulSlot" + _loc3_;
            _loc1_ = new FairRaceChangelSoulGrid(m_content["fla_mcSoulView"][_loc2_]);
            _loc1_.m_slotId = _loc3_;
            _loc1_.addEventListener("click",onSlotClickHandler);
            m_slotVec.push(_loc1_);
            _loc3_++;
         }
         resetAfterLoad();
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:FairRaceChangelSoulGrid = param1.currentTarget as FairRaceChangelSoulGrid;
         if(!_loc3_.getData())
         {
            return;
         }
         var _loc2_:int = _loc3_.getOrder();
         if(_loc2_ > 0)
         {
            FairRaceControl.getInstance().updateSoulCache(0,_loc2_);
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = FairRaceControl.getInstance().getCanSelectOrder();
            if(_loc2_ > 0)
            {
               if(!FairRaceControl.getInstance().checkCanWar(_loc3_.getData()))
               {
                  PromptControl.getInstance().autoDestroyText("已有相同武魂在出战阵容中");
                  return;
               }
               if(_loc3_.getData() && _loc3_.getData().ball.soulBallLv < 100)
               {
                  PromptControl.getInstance().autoDestroyText("武魂等级不能小于100级");
                  return;
               }
               FairRaceControl.getInstance().updateSoulCache(_loc3_.getData().slotId,_loc2_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("上阵武魂已满");
            }
         }
         _loc3_.updateOrder(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "FairCompetition";
         m_className = "SJ_FairCompetition_AdjustPanel";
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function onBtnChangeClicked(param1:MouseEvent) : void
      {
         var _loc2_:Array = null;
         if(FairRaceControl.getInstance().checkCanChange())
         {
            _loc2_ = FairRaceControl.getInstance().soulCache;
            FairRaceSend.sendGetFairRaceSoulPosition(_loc2_[0],_loc2_[1],_loc2_[2]);
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:FairRaceChangelSoulGrid = null;
         var _loc4_:SoulSlotData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _loc1_ = m_slotVec[_loc3_];
            _loc4_ = SoulModel.getInstance().getSoul(_loc3_ + 1);
            if(_loc4_ && _loc4_.ball)
            {
               _loc1_.enabled = true;
               _loc1_.update(_loc4_);
               _loc2_ = FairRaceControl.getInstance().getSlotOrder(_loc4_.slotId);
               _loc1_.updateOrder(_loc2_);
               if(_loc2_ > 0)
               {
                  FairRaceControl.getInstance().updateSoulCache(_loc1_.getData().slotId,_loc2_);
               }
            }
            else
            {
               _loc1_.enabled = false;
               _loc1_.clear();
            }
            _loc3_++;
         }
      }
   }
}

