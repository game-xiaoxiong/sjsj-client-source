package ui.pkkingevaluate
{
   import control.data.PKKingDanData;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.PackRewardConfigData;
   import data.PackRewardConfigDataItem;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import net.protocol.compete.Send;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.window.WindowPage;
   import utils.CommonUtils;
   import utils.DateManage;
   
   public class PKKingEvaluateFirst extends WindowPage
   {
      
      private var m_btnGet:F_button;
      
      private var m_btnHasGet:F_button;
      
      private var m_vecRewards:Vector.<F_absGrid>;
      
      private var m_mcDan:MovieClip;
      
      private var m_mcCertHolder:MovieClip;
      
      private var m_resetBmp:ResetBitmap;
      
      public function PKKingEvaluateFirst(param1:MovieClip, param2:int, param3:DisplayObjectContainer = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function initName() : void
      {
         var _loc1_:int = 0;
         m_btnGet = new F_button(m_content["fla_btnGet"]);
         m_btnHasGet = new F_button(m_content["fla_btnHasGet"]);
         m_btnHasGet.enabled = false;
         m_mcCertHolder = m_content["fla_mcCertHolder"];
         m_resetBmp = new ResetBitmap();
         m_mcCertHolder.addChild(m_resetBmp);
         m_mcDan = m_content["fla_mcDan"];
         m_mcDan.stop();
         m_vecRewards = new Vector.<F_absGrid>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_vecRewards.push(new F_absGrid(_loc1_,m_content["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
      }
      
      override public function addInit() : void
      {
         m_btnGet.addEventListener("click",onGo);
         var _loc2_:Date = DateManage.getInstance().getCheckedTime();
         var _loc1_:int = _loc2_.monthUTC + 1;
         if(_loc2_.monthUTC == 0)
         {
            m_resetBmp.getBitmapDataByStr("PKKingEvaluateUI_Cert12");
         }
         else
         {
            m_resetBmp.getBitmapDataByStr("PKKingEvaluateUI_Cert" + (_loc1_ - 1));
         }
      }
      
      override public function removeInit() : void
      {
         m_btnGet.removeEventListener("click",onGo);
      }
      
      private function onGo(param1:MouseEvent) : void
      {
         if(PKKingControl.getInstance().iLastIdx == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你上期没有进行段位赛，没奖励可领取");
            return;
         }
         if(!CommonUtils.checkBagEnoughWithNum(1,0))
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("背包格子不够，整理背包再来哦");
            return;
         }
         Send.requestPKDanReward();
      }
      
      override public function refresh(param1:int) : void
      {
         var _loc10_:Array = null;
         super.refresh(param1);
         if(m_btnGet == null)
         {
            return;
         }
         if(PKKingControl.getInstance().iRewardStatus == 0)
         {
            m_btnGet.visible = true;
            m_btnHasGet.visible = false;
            if(PKKingControl.getInstance().IS_HAS_REWARD_SHOW)
            {
               m_btnGet.visible = false;
            }
         }
         else
         {
            m_btnGet.visible = false;
            m_btnHasGet.visible = true;
         }
         var _loc2_:int = int(GameData.me.iDan);
         var _loc5_:int = PKKingControl.getInstance().iLastIdx;
         var _loc9_:int = PKKingControl.getInstance().iFixed;
         var _loc6_:int = PKKingControl.getInstance().iLastIdx;
         if(_loc9_ == 1)
         {
            m_mcDan.gotoAndStop(_loc5_ + 4);
         }
         else
         {
            m_mcDan.gotoAndStop(_loc5_);
            if(_loc6_ > 10)
            {
               _loc6_ = 10;
            }
         }
         var _loc3_:Date = DateManage.getInstance().getCheckedTime();
         var _loc7_:int = int(PKKingDanData.instance.getDanPackId(_loc3_.fullYearUTC,_loc3_.monthUTC + 1,_loc6_));
         if(_loc7_ <= 0)
         {
            return;
         }
         var _loc8_:PackRewardConfigDataItem = PackRewardConfigData.getInstance().getItem(_loc7_);
         var _loc4_:int = 0;
         if(_loc8_ && _loc8_.rawList && _loc8_.rawList.length > 0)
         {
            _loc10_ = [];
            for each(var _loc11_:PropBaseData in _loc8_.rawList)
            {
               m_vecRewards[_loc4_].addOrUpdateIcon(_loc11_);
               _loc4_++;
            }
         }
      }
   }
}

