package ui.room
{
   import control.data.PKKingDanData;
   import data.GameData;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import render.role.PlayerFashion;
   import ui.pkkingevaluate.PKKingEvaluateControl;
   import ui.room.PKKing.PKKingControl;
   import ui.room.PKKing.PKKingData;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   
   public class PKKingDan
   {
      
      private static const PKCOUNT:int = 6;
      
      private var m_mcView:MovieClip;
      
      private var m_danProgress:F_progressBar;
      
      private var m_btnGetReward:F_button;
      
      private var m_mcTask:MovieClip;
      
      private var m_txtTaskInfo:F_label;
      
      private var m_txtDan:F_label;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_PKValues:Vector.<F_label>;
      
      private var m_mcDan:MovieClip;
      
      private var m_tip:F_itemTip;
      
      public function PKKingDan(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initView();
      }
      
      private function initView() : void
      {
         var _loc4_:int = 0;
         m_danProgress = new F_progressBar(m_mcView["fla_mcProgress"]);
         m_danProgress.maxValue = 100;
         m_tip = new F_itemTip(m_mcView["fla_mcProgress"]);
         m_btnGetReward = new F_button(m_mcView["fla_btnReward"]);
         m_btnGetReward.addEventListener("click",onGetReward);
         m_btnGetReward.visible = true;
         m_mcTask = m_mcView["fla_mcTask"];
         m_txtTaskInfo = new F_label(m_mcTask["fla_mcTaskInfo"]["fla_txtTaskInfo"]);
         m_txtDan = new F_label(m_mcView["fla_txtDan"]);
         m_txtDan.visible = false;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconVisible(false);
         var _loc1_:MovieClip = m_mcView["fla_mcClosthesHodler"];
         _loc1_.addChild(m_playerFashion);
         var _loc5_:Date = DateManage.getInstance().getCheckedTime();
         var _loc2_:int = _loc5_.monthUTC + 1;
         var _loc3_:String = PKKingDanData.instance.getDanInfo("SuitIds",_loc2_);
         resetFashionShow(_loc3_);
         m_PKValues = new Vector.<F_label>();
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            m_PKValues.push(new F_label(m_mcView["fla_txtShuZi" + _loc4_.toString()]));
            m_PKValues[_loc4_].text = "0";
            _loc4_++;
         }
         m_mcDan = m_mcView["fla_mcDan"];
         m_mcDan.stop();
         updateDanData();
      }
      
      public function updateDanData() : void
      {
         if(m_mcView == null)
         {
            return;
         }
         if(PKKingControl.getInstance().IS_SHOW == false)
         {
            m_mcView.visible = false;
            return;
         }
         m_mcView.visible = true;
         var _loc5_:int = int(GameData.me.iDan);
         var _loc4_:String = PKKingDanData.instance.getDanInfo("Name",_loc5_);
         m_txtDan.text = _loc4_;
         m_mcDan.gotoAndStop(_loc5_);
         var _loc3_:int = PKKingData.duelValue;
         var _loc1_:int = int(PKKingDanData.instance.getDanInfo("AllExp",_loc5_));
         var _loc2_:int = int(PKKingDanData.instance.getDanInfo("UpExp",_loc5_));
         m_danProgress.nowVariable = _loc2_;
         m_danProgress.maxValue = _loc1_;
         if(_loc3_ < 0)
         {
            m_danProgress.nowValue = 0;
         }
         else
         {
            m_danProgress.nowValue = _loc3_;
         }
         m_btnGetReward.enabled = true;
         m_tip.tipWidth = 100;
         m_tip.tipContent = "起始值：" + (_loc1_ - _loc2_) + "\n最高值：" + _loc1_;
         if(_loc5_ > 10)
         {
            if(PKKingControl.getInstance().iIsFixed == 0)
            {
               m_mcTask.visible = true;
               m_txtTaskInfo.text = "连续胜利10场（" + PKKingControl.getInstance().iWinCnt + "/10）";
            }
            else
            {
               m_mcTask.visible = false;
            }
         }
         else
         {
            m_mcTask.visible = false;
         }
         m_PKValues[0].visible = false;
         m_PKValues[0].text = PKKingData.duelValue.toString();
         m_PKValues[0].visible = "";
         if(PKKingData.todayJoinNum >= 6)
         {
            m_PKValues[1].htmlText = "本日积分：" + PKKingData.todayIntegral.toString();
         }
         else
         {
            m_PKValues[1].htmlText = 6 - PKKingData.todayJoinNum + "场后 本日可获得积分";
         }
         m_PKValues[2].text = PKKingData.integral.toString();
         m_PKValues[3].text = "";
      }
      
      private function onGetReward(param1:MouseEvent) : void
      {
         if(PKKingControl.getInstance().iRewardStatus == 0 && PKKingControl.getInstance().iLastIdx != 0)
         {
            PKKingEvaluateControl.instance.showPKKingEvaluatePanel(2);
         }
         else
         {
            PKKingEvaluateControl.instance.showPKKingEvaluatePanel();
         }
      }
      
      private function resetFashionShow(param1:String) : void
      {
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         if(param1 == null)
         {
            return;
         }
         var _loc3_:PlayerData = new PlayerData();
         _loc3_.sex = GameData.me.sex;
         var _loc4_:Array = param1.split(/,/);
         for each(var _loc6_:String in _loc4_)
         {
            _loc2_ = _loc6_.split(",");
            _loc5_ = GameData.g_propList.getProp(_loc2_[0]);
            if(!_loc5_ || _loc5_.ItemKind1 != 1)
            {
               continue;
            }
            switch(int(_loc5_.ItemKind2) - 7)
            {
               case 0:
                  _loc3_.suitHeadId = _loc5_.itemId;
                  break;
               case 1:
                  _loc3_.suitSoulId = _loc5_.itemId;
                  break;
               case 2:
                  _loc3_.suitWeaponId = _loc5_.itemId;
                  break;
               case 3:
                  _loc3_.suitBackId = _loc5_.itemId;
                  break;
               case 13:
                  _loc3_.suiteFace = _loc5_.itemId;
                  break;
               case 14:
                  _loc3_.suiteTrousers = _loc5_.itemId;
                  break;
               case 15:
                  _loc3_.suiteShoes = _loc5_.itemId;
                  break;
               case 16:
                  _loc3_.suiteBackground = _loc5_.itemId;
            }
         }
         m_playerFashion.reset(_loc3_);
      }
   }
}

