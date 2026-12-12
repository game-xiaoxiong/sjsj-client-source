package ui.compete
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import control.map.MapControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import newFunc.fairRace.FairRaceControl;
   import ui.base.BitmapNumber;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.text.F_playerName;
   import uiComponent.text.F_textInput;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class CompeteEvaluatePanel extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_textWinnerName:F_playerName;
      
      private var m_playerItemVec:Vector.<CompeteEvaluatePlayerItem>;
      
      private var m_countDownTime:int;
      
      private var m_countBitmap:BitmapNumber;
      
      private var m_reportBtn1:SimpleButton;
      
      private var m_reportBtn2:SimpleButton;
      
      private var m_closeBtn:SimpleButton;
      
      private var m_reportMc:MovieClip;
      
      private var m_saveBtn:SimpleButton;
      
      private var m_checkBox1:CheckBoxProxy;
      
      private var m_checkBox2:CheckBoxProxy;
      
      private var m_textInput:F_textInput;
      
      private var m_hidenBtn:SimpleButton;
      
      private var m_player1:PlayerData;
      
      private var m_player2:PlayerData;
      
      private var m_mapId:int;
      
      private var m_token:String;
      
      public function CompeteEvaluatePanel()
      {
         super();
         this.layer = 9;
         closeByEsc = false;
         m_playerItemVec = new Vector.<CompeteEvaluatePlayerItem>();
         initName();
         this.addChild(this.m_content);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_CompeteEvaluatePanel") as MovieClip;
         m_textWinnerName = new F_playerName(m_content["fla_textWinnerName"] as TextField);
         m_countBitmap = new BitmapNumber("fla_number",35);
         m_countBitmap.length = 1;
         SWFUtils.replaceDisplayObject(m_content["fla_mcNumber"],m_countBitmap);
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer2"] as MovieClip,1,1));
         m_playerItemVec.push(new CompeteEvaluatePlayerItem(m_content["fla_mcPlayer5"] as MovieClip,-1,1));
         m_reportBtn1 = m_content["fla_reportBtn1"] as SimpleButton;
         m_reportBtn1.addEventListener("click",onReportClick);
         m_reportBtn2 = m_content["fla_reportBtn2"] as SimpleButton;
         m_reportBtn2.addEventListener("click",onReportClick);
         m_closeBtn = m_content["fla_btnClose"] as SimpleButton;
         m_closeBtn.addEventListener("click",onCloseClick);
         m_reportMc = m_content["fla_reportMc"];
         m_saveBtn = m_reportMc["fla_saveBtn"] as SimpleButton;
         m_saveBtn.addEventListener("click",onSaveClick);
         m_hidenBtn = m_reportMc["fla_btnHiden"] as SimpleButton;
         m_hidenBtn.addEventListener("click",onHidenClick);
         var _loc1_:MovieClip = m_reportMc["fla_checkBox1"]["fla_checkBox"] as MovieClip;
         var _loc2_:MovieClip = m_reportMc["fla_checkBox2"]["fla_checkBox"] as MovieClip;
         m_checkBox1 = new CheckBoxProxy(_loc1_);
         m_checkBox1.select = false;
         m_checkBox1.addEventListener("click",onCheckBox1Click);
         m_checkBox2 = new CheckBoxProxy(_loc2_);
         m_checkBox2.select = false;
         m_checkBox2.addEventListener("click",onCheckBox2Click);
         m_textInput = new F_textInput(m_reportMc["fla_txtDesc"]);
         this.m_reportMc.visible = false;
      }
      
      private function onSaveClick(param1:MouseEvent) : void
      {
         var _loc3_:String = GameData.me.id + "|" + GameData.me.name + "|";
         var _loc4_:String = "";
         if(m_player1 && m_player2)
         {
            if(m_player1.id == GameData.me.id)
            {
               _loc3_ += "胜";
               _loc4_ = m_player2.id + "|" + m_player2.name + "|" + "负";
            }
            else
            {
               _loc3_ += "负";
               _loc4_ = m_player1.id + "|" + m_player1.name + "|" + "胜";
            }
         }
         var _loc5_:String = "";
         if(m_checkBox1.select)
         {
            _loc5_ += "使用外挂";
         }
         if(m_checkBox2.select)
         {
            if(m_checkBox1.select)
            {
               _loc5_ = _loc5_ + "|" + "使用加速";
            }
            else
            {
               _loc5_ += "使用加速";
            }
         }
         var _loc2_:Array = new Array({
            "serverid":ServerList.lineId,
            "fightType":RoomControl.getInstance().stateData.roomType,
            "fightid":m_token,
            "mapid":m_mapId,
            "server":CommonUtils.getServerDesc(),
            "time":DateManage.getInstance().getReportTime().time,
            "reporter":_loc3_,
            "reported":_loc4_,
            "reportItem":_loc5_,
            "Desc":m_textInput.text
         });
         ReportLogUtils.send(_loc2_,"battleReport");
         PromptControl.getInstance().autoDestroyText("提交成功，感谢你的举报");
         onCloseClick(null);
      }
      
      private function onReportClick(param1:MouseEvent) : void
      {
         this.m_reportMc.visible = true;
      }
      
      private function onHidenClick(param1:MouseEvent) : void
      {
         this.m_reportMc.visible = false;
         m_checkBox1.select = false;
         m_checkBox2.select = false;
         m_textInput.text = "";
      }
      
      private function onCloseClick(param1:MouseEvent) : void
      {
         onHidenClick(null);
         CompeteViewControl.getInstance().hideCompeteEvaluate();
      }
      
      private function onCheckBox1Click(param1:MouseEvent) : void
      {
      }
      
      private function onCheckBox2Click(param1:MouseEvent) : void
      {
      }
      
      override public function show() : void
      {
         super.show();
         m_mapId = MapControl.getInstance().mapData.id;
         m_token = ServerList.gameserToken;
         this.m_reportBtn1.visible = false;
         this.m_reportBtn2.visible = false;
         m_player1 = CompeteModule.getInstance().competeEvaluateData.winner.playerData;
         m_player2 = CompeteModule.getInstance().competeEvaluateData.loser.playerData;
         if(m_player1 && m_player2)
         {
            if(GameData.me.id == m_player1.id || GameData.me.id == m_player2.id)
            {
               if(m_player1.id == GameData.me.id)
               {
                  this.m_reportBtn2.visible = true;
               }
               else
               {
                  this.m_reportBtn1.visible = true;
               }
            }
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc3_:CompeteEvaluatePlayerItem = null;
         var _loc2_:Boolean = false;
         m_countBitmap.visible = false;
         for each(_loc3_ in this.m_playerItemVec)
         {
            _loc3_.refresh(param1);
            if(_loc3_.animationOver)
            {
               _loc2_ = true;
            }
         }
         if(_loc2_)
         {
            if(m_player1 && m_player2)
            {
               if(GameData.me.id != m_player1.id && GameData.me.id != m_player2.id)
               {
                  m_countDownTime -= param1;
                  this.m_countBitmap.visible = true;
                  this.m_countBitmap.number = int(m_countDownTime / 1000);
                  if(m_countDownTime < 0)
                  {
                     CompeteViewControl.getInstance().hideCompeteEvaluate();
                  }
               }
            }
         }
      }
      
      override public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
         PKKingControl.getInstance().removeDanReward();
      }
      
      public function play() : void
      {
         var _loc2_:CompeteEvaluatePlayerItem = null;
         TweenControl.getInstance().addTween(this);
         if(CompeteModule.getInstance().competeEvaluateData.winner)
         {
            m_textWinnerName.update(CompeteModule.getInstance().competeEvaluateData.winner.playerData);
         }
         for each(_loc2_ in this.m_playerItemVec)
         {
            _loc2_.clear();
         }
         m_countDownTime = CompeteModule.getInstance().competeCountDownTime * 1000;
         var _loc1_:MovieClip = PKKingControl.getInstance().danReward;
         if(_loc1_)
         {
            _loc1_.x = 286;
            _loc1_.y = 238;
            m_content.addChild(_loc1_);
            PKKingControl.getInstance().onShowReward();
         }
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            PKRaceControl.getInstance().showBoxRewardTip();
         }
         if(RoomControl.getInstance().checkInRoomType(52))
         {
            BeastRaceControl.getInstance().showBoxRewardTip();
         }
         if(RoomControl.getInstance().checkInRoomType(53))
         {
            FairRaceControl.getInstance().showBoxRewardTip();
         }
      }
   }
}

