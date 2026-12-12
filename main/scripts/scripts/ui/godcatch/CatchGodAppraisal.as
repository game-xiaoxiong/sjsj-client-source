package ui.godcatch
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.data.DataWeaponGhostControl;
   import data.GameData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import func.rewardBubble.RewardBubbleControl;
   import net.protocol.godcatch.GodCatchSend;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class CatchGodAppraisal extends F_window implements ITween
   {
      
      private var m_btnGet:F_button;
      
      private var m_btnAppraisal:F_button;
      
      private var m_btnAppraisal5:F_button;
      
      private var m_clickedAppraisalButton:F_button;
      
      private var m_animatingAppraisalButton:F_button;
      
      private var m_vecItems:Vector.<AppraisalGodItem>;
      
      private var m_vecMC:Vector.<MovieClip>;
      
      private var m_iGodId:int;
      
      private var m_txtLeftCount:F_label;
      
      private var m_oldGod:Array;
      
      private var _leftCount:int;
      
      public function CatchGodAppraisal(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["WeaponGhostAppraisal"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_WeaponGhost_Appraisal") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
         TweenControl.getInstance().addTween(this);
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
         TweenControl.getInstance().addTween(this);
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         TweenControl.getInstance().removeTween(this);
         m_oldGod = null;
         GodSelectedControl.getInstance()._currentAppraisalLotterySoul = 0;
      }
      
      private function initPanel() : void
      {
         m_btnGet = new F_button(m_mainView["fla_btnGet"]);
         m_btnGet.addEventListener("click",onClick);
         m_btnAppraisal = new F_button(m_mainView["fla_btnAppraisal"]);
         m_btnAppraisal.addEventListener("click",onClickAppraisal);
         m_btnAppraisal5 = new F_button(m_mainView["fla_btnAppraisal5"]);
         m_btnAppraisal5.addEventListener("click",onClickAppraisal5);
         var _loc1_:int = 0;
         m_vecItems = new Vector.<AppraisalGodItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_vecItems.push(new AppraisalGodItem(m_mainView["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         m_vecMC = new Vector.<MovieClip>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_vecMC.push(m_mainView["fla_mcMovie" + _loc1_]);
            m_vecMC[_loc1_].stop();
            if(_loc1_ == 0)
            {
               m_vecMC[_loc1_].addFrameScript(m_vecMC[_loc1_].totalFrames - 1,onEnd);
            }
            _loc1_++;
         }
         m_btnGet.visible = false;
         m_txtLeftCount = new F_label(m_mainView["fka_txtLeftCount"]);
      }
      
      public function calcLeftCount(param1:AppraisalGodData) : void
      {
         var _loc2_:CatchGodData = null;
         var _loc3_:int = 0;
         var _loc4_:int = param1.SoulId;
         GodSelectedControl.getInstance()._currentAppraisalLotterySoul = param1.SoulId;
         m_txtLeftCount.text = "剩余次数: 0";
         _leftCount = 0;
         if(_loc4_ > 0)
         {
            _loc2_ = GodCatchControl.instance.getCatchGodDataBySoulId(_loc4_);
            if(_loc2_ && _loc2_.GodList)
            {
               for each(var _loc5_:Array in _loc2_.GodList)
               {
                  if(_loc5_[0] == param1.Quality)
                  {
                     _loc3_ = _loc5_[1] / 100;
                     m_txtLeftCount.text = "剩余次数: " + _loc3_;
                     _leftCount = _loc3_;
                     break;
                  }
               }
            }
         }
      }
      
      public function updateData(param1:Boolean = false) : void
      {
         var _loc4_:int = 0;
         if(param1)
         {
            m_animatingAppraisalButton = m_clickedAppraisalButton;
            if(m_animatingAppraisalButton)
            {
               m_animatingAppraisalButton.enabled = false;
            }
            showMovie(true);
            return;
         }
         var _loc5_:int = int(m_vecItems.length);
         var _loc3_:Vector.<AppraisalGodData> = GodCatchControl.instance.vecAppraisalData;
         var _loc2_:int = int(_loc3_.length);
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            if(_loc4_ < _loc2_)
            {
               m_vecItems[_loc4_].updateData(_loc3_[_loc4_]);
               if(_loc3_[_loc4_].God > 0)
               {
                  m_btnGet.visible = true;
                  m_iGodId = _loc3_[_loc4_].God;
                  calcLeftCount(_loc3_[_loc4_]);
               }
               else
               {
                  m_btnGet.visible = false;
                  calcLeftCount(_loc3_[_loc4_]);
               }
            }
            else
            {
               m_vecItems[_loc4_].updateData(null);
            }
            _loc4_++;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc4_:Vector.<AppraisalGodData> = undefined;
         var _loc3_:AppraisalGodData = null;
         var _loc6_:int = 0;
         _loc4_ = undefined;
         _loc3_ = null;
         var _loc5_:WeaponGhostData = GameData.g_weaponGhostList.getProp(m_iGodId);
         if(_loc5_)
         {
            _loc5_.actId += 1;
            RewardBubbleControl.getInstance().addWeaponGhostBubble(_loc5_,new Point(418,258),1);
         }
         var _loc7_:int = GodCatchControl.instance.iSeletedSoulId;
         var _loc2_:CatchGodData = GodCatchControl.instance.getCatchGodDataBySoulId(_loc7_);
         if(_loc2_)
         {
            if(_loc2_.GodList)
            {
               if(m_oldGod && m_oldGod.length)
               {
                  _loc4_ = new Vector.<AppraisalGodData>();
                  _loc3_ = new AppraisalGodData();
                  _loc3_.SoulId = m_oldGod[0];
                  _loc3_.Quality = m_oldGod[1];
                  _loc4_.push(_loc3_);
                  GodCatchControl.instance.vecAppraisalData = _loc4_;
                  updateData();
                  return;
               }
               for each(var _loc8_:Array in _loc2_.GodList)
               {
                  _loc6_ = _loc8_[1] * 100 / 100;
                  if(_loc6_ >= 100)
                  {
                     _loc4_ = new Vector.<AppraisalGodData>();
                     _loc3_ = new AppraisalGodData();
                     _loc3_.SoulId = GodCatchControl.instance.iSeletedSoulId;
                     _loc3_.Quality = _loc8_[0];
                     _loc4_.push(_loc3_);
                     GodCatchControl.instance.vecAppraisalData = _loc4_;
                     updateData();
                     return;
                  }
               }
            }
         }
         this.hide();
      }
      
      private function onClickAppraisal(param1:MouseEvent) : void
      {
         if(m_animatingAppraisalButton)
         {
            return;
         }
         if(DataWeaponGhostControl.getInstance().emptyGrids <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("器灵背包满了");
            return;
         }
         if(_leftCount < 1)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("剩余次数不足");
            return;
         }
         var _loc2_:Vector.<AppraisalGodData> = GodCatchControl.instance.vecAppraisalData;
         if(_loc2_)
         {
            for each(var _loc3_:AppraisalGodData in _loc2_)
            {
               m_clickedAppraisalButton = m_btnAppraisal;
               GodCatchSend.requestAppraisalGod(_loc3_.SoulId,_loc3_.Quality,1);
               m_oldGod = [_loc3_.SoulId,_loc3_.Quality];
            }
         }
      }
      
      private function onClickAppraisal5(param1:MouseEvent) : void
      {
         if(m_animatingAppraisalButton)
         {
            return;
         }
         if(DataWeaponGhostControl.getInstance().emptyGrids <= 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("器灵背包满了");
            return;
         }
         if(_leftCount < 5)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("剩余次数不足");
            return;
         }
         var _loc2_:Vector.<AppraisalGodData> = GodCatchControl.instance.vecAppraisalData;
         if(_loc2_)
         {
            for each(var _loc3_:AppraisalGodData in _loc2_)
            {
               m_clickedAppraisalButton = m_btnAppraisal5;
               GodCatchSend.requestAppraisalGod(_loc3_.SoulId,_loc3_.Quality,5);
               m_oldGod = [_loc3_.SoulId,_loc3_.Quality];
            }
         }
      }
      
      private function onEnd() : void
      {
         var _loc1_:Array = null;
         showMovie(false);
         updateData();
         if(m_animatingAppraisalButton)
         {
            m_animatingAppraisalButton.enabled = true;
            m_animatingAppraisalButton = null;
         }
         if(GodCatchControl.instance.m_appraisalLotteryPending)
         {
            GodCatchControl.instance.m_appraisalLotteryPending = false;
            _loc1_ = GodSelectedControl.getInstance().m_lotteryResultList;
            GodSelectedControl.getInstance().openSearchLotteryByNum(_loc1_ ? _loc1_.length : 0,"CatchGodAppraisal");
         }
      }
      
      private function showMovie(param1:Boolean) : void
      {
         for each(var _loc2_:MovieClip in m_vecMC)
         {
            if(param1)
            {
               _loc2_.gotoAndPlay(1);
            }
            else
            {
               _loc2_.gotoAndStop(1);
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         if(m_vecItems)
         {
            for each(var _loc2_:AppraisalGodItem in m_vecItems)
            {
               _loc2_.updateIcon(param1);
            }
         }
      }
   }
}

