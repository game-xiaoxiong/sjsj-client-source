package ui.compete
{
   import control.CompeteLevelDataControl;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import control.load.ResetBitmap;
   import control.room.PK2Control;
   import control.room.RoomControl;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import func.barracks.godCamp.godcampBless.GodCampBlessDataControl;
   import net.protocol.chat.Send;
   import render.role.PlayerFashion;
   import ui.loading.base.PKWarSoulItem;
   import ui.options.OptionsControl;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import uiComponent.tip.F_itemTip;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class CompeteEvaluatePlayerItem extends UIComponent
   {
      
      private static const DOUBLE_HIT:int = 0;
      
      private static const HURT_COUNT:int = 1;
      
      private static const WIN_COUNT:int = 2;
      
      private static const EXP:int = 3;
      
      private static const ICON:int = 4;
      
      private var m_content:MovieClip;
      
      private var m_textDoubleHit:F_label;
      
      private var m_textHurtCount:F_label;
      
      private var m_textWinCount:F_label;
      
      private var m_textWinDesc:F_label;
      
      private var m_mcExpBar:MovieClip;
      
      private var m_textCompeteExp:F_label;
      
      private var m_textPlayerName:F_playerName;
      
      private var m_mcRedBackground:MovieClip;
      
      private var m_textCompeteLevel:F_label;
      
      private var m_textExpNum:F_label;
      
      private var m_timeCount:int;
      
      private var m_isShow:Boolean = false;
      
      private var m_index:int;
      
      private var m_type:int;
      
      private const timeArr:Array = [500,500,500,1000,500];
      
      private const speed:Array = [20,20,10,60];
      
      private var m_checked:Boolean;
      
      private var m_origionCompeteLevel:int;
      
      private var m_origionCompeteExp:int;
      
      private var m_isOver:Boolean;
      
      private var m_mcCompeteLevelIcon:ResetBitmap;
      
      private var m_duelMC:MovieClip;
      
      private var m_winNumMC:MovieClip;
      
      private var m_playerHolder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_btnFriend:SimpleButton;
      
      private var m_data:CompeteEvaluatePlayerItemData;
      
      private var m_mcPK2Icon:MovieClip;
      
      private var m_mcPK2IconMcVec:Vector.<F_itemTip>;
      
      private var m_PK2IconVec:Vector.<ResetBitmap>;
      
      private var m_warSoul:MovieClip;
      
      private var m_soulList:Vector.<PKWarSoulItem>;
      
      public function CompeteEvaluatePlayerItem(param1:MovieClip, param2:int, param3:int)
      {
         super();
         m_content = param1;
         this.m_index = param2;
         m_type = param3;
         this.initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ResetBitmap = null;
         _loc2_ = 0;
         if(m_content["fla_textDoubleHit"])
         {
            m_textDoubleHit = new F_label(m_content["fla_textDoubleHit"] as TextField);
            m_textHurtCount = new F_label(m_content["fla_textHurtCount"] as TextField);
         }
         m_textWinCount = new F_label(m_content["fla_textWinCount"] as TextField);
         if(m_content["fla_textWinDesc"])
         {
            m_textWinDesc = new F_label(m_content["fla_textWinDesc"] as TextField);
         }
         m_textCompeteLevel = new F_label(m_content["fla_textCompeteLevel"] as TextField);
         m_textExpNum = new F_label(m_content["fla_textExpNum"] as TextField);
         m_mcExpBar = m_content["fla_mcExpBar"] as MovieClip;
         m_textCompeteExp = new F_label(m_content["fla_textCompeteExp"] as TextField);
         m_textPlayerName = new F_playerName(m_content["fla_textPlayerName"] as TextField);
         m_mcCompeteLevelIcon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcCompeteLevelIcon"] as MovieClip,m_mcCompeteLevelIcon);
         m_mcRedBackground = m_content["fla_mcRedBackground"] as MovieClip;
         m_textPlayerName.showFrame = true;
         m_playerHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconPosition(-49,-65);
         m_playerFashion.renderBackground(false);
         m_playerHolder.addChild(m_playerFashion);
         m_btnFriend = m_content["fla_btnFriend"] as SimpleButton;
         if(m_type == 2)
         {
            m_playerFashion.setNationIconVisible(false);
            m_playerFashion.setNationIconPosition(-35,-30);
            m_mcPK2Icon = m_content["fla_mcPk2Icon"];
            if(m_mcPK2Icon)
            {
               m_PK2IconVec = new Vector.<ResetBitmap>();
               m_mcPK2IconMcVec = new Vector.<F_itemTip>();
               _loc2_ = 1;
               while(_loc2_ <= 3)
               {
                  m_mcPK2IconMcVec.push(new F_itemTip(m_mcPK2Icon["fla_mcPk2Icon" + _loc2_]));
                  _loc1_ = new ResetBitmap();
                  (m_mcPK2Icon["fla_mcPk2Icon" + _loc2_] as MovieClip).addChild(_loc1_);
                  m_PK2IconVec.push(_loc1_);
                  _loc2_++;
               }
            }
         }
         else if(m_type == 3)
         {
         }
         m_warSoul = m_content["fla_mcWarSoul"] as MovieClip;
         if(m_warSoul)
         {
            m_soulList = new Vector.<PKWarSoulItem>();
            m_soulList.length = 4;
            _loc2_ = 1;
            while(_loc2_ <= 3)
            {
               m_soulList[_loc2_] = new PKWarSoulItem(m_warSoul["fla_mcSoulItem" + _loc2_],_loc2_);
               _loc2_++;
            }
         }
         this.isShow = true;
         this.isShow = false;
      }
      
      public function setSoul() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(m_warSoul)
         {
            _loc2_ = int(m_data.playerData.wheelSoulIndex);
            if(m_data.result != 0)
            {
               _loc2_ += 1;
            }
            _loc1_ = 0;
            while(_loc1_ < m_data.playerData.wheelSoulList.length)
            {
               m_soulList[_loc1_ + 1].setSoul(m_data.playerData.wheelSoulList[_loc1_],_loc1_ + 1 < _loc2_);
               _loc1_++;
            }
         }
      }
      
      public function clear() : void
      {
         this.m_timeCount = 0;
         m_checked = false;
         this.isShow = false;
         m_isOver = false;
         this.refresh(0);
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_isOver)
         {
            return;
         }
         m_timeCount += param1;
         if(m_index > 0)
         {
            showWinner();
         }
         else if(m_index < 0)
         {
            showLoser();
         }
         else
         {
            showNull();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      private function set isShow(param1:Boolean) : void
      {
         if(this.m_isShow != param1)
         {
            this.m_isShow = param1;
            if(!m_isShow)
            {
               if(m_textHurtCount)
               {
                  this.m_textHurtCount.visible = false;
                  this.m_textDoubleHit.visible = false;
               }
               this.m_textCompeteExp.visible = false;
               this.m_textPlayerName.visible = false;
               this.m_textWinCount.visible = false;
               m_mcRedBackground.visible = false;
               m_mcCompeteLevelIcon.visible = false;
               m_textCompeteLevel.visible = false;
               m_textExpNum.visible = false;
               m_mcExpBar.visible = false;
               m_mcExpBar.stop();
               this.m_btnFriend.visible = false;
               this.m_playerFashion.reset(null);
               this.hideAllIcon();
            }
            else
            {
               this.m_textPlayerName.visible = true;
               m_mcRedBackground.visible = true;
            }
         }
      }
      
      private function showNull() : void
      {
         this.isShow = false;
      }
      
      private function showWinner() : void
      {
         var _loc1_:CompeteEvaluatePlayerItemData = CompeteModule.getInstance().competeEvaluateData.getWinnerById(m_index - 1);
         if(_loc1_)
         {
            this.isShow = true;
            this.showData(_loc1_);
         }
         else
         {
            this.isShow = false;
         }
      }
      
      private function showLoser() : void
      {
         var _loc1_:CompeteEvaluatePlayerItemData = CompeteModule.getInstance().competeEvaluateData.getLoserById(-m_index - 1);
         if(_loc1_)
         {
            this.isShow = true;
            this.showData(_loc1_);
         }
         else
         {
            this.isShow = false;
         }
      }
      
      private function onFriend(param1:MouseEvent) : void
      {
         m_btnFriend.visible = false;
         Send.findFriendByName(m_data.playerData.name);
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         OptionsControl.getInstance().showList(3,m_data.playerData);
         trace("打开Option");
      }
      
      private function showWarSoulList() : void
      {
         var _loc1_:Boolean = RoomControl.getInstance().checkInWheelRoom();
         if(m_warSoul)
         {
            m_warSoul.visible = _loc1_;
         }
         m_mcCompeteLevelIcon.visible = !_loc1_;
         m_textCompeteExp.visible = !_loc1_;
         m_textCompeteLevel.visible = !_loc1_;
         m_textExpNum.visible = !_loc1_;
         m_mcExpBar.visible = !_loc1_;
         if(_loc1_)
         {
            if(m_data.playerData.wheelSoulList)
            {
               setSoul();
            }
            if(m_textWinDesc)
            {
               this.m_textWinDesc.text = "个人胜率";
            }
            this.m_textWinCount.text = m_data.playerData.wheelWinRate / 100 + "%";
            if(m_data.playerData.id == GameData.me.id)
            {
               PKRaceControl.getInstance().sendJSON(m_data.result);
            }
         }
         else if(RoomControl.getInstance().checkInRoomType(52))
         {
            if(m_textWinDesc)
            {
               this.m_textWinDesc.text = "个人胜率";
            }
            this.m_textWinCount.text = m_data.playerData.beastWinRate / 100 + "%";
            if(m_data.playerData.id == GameData.me.id)
            {
               BeastRaceControl.getInstance().sendJSON(m_data.result);
            }
         }
         else if(RoomControl.getInstance().checkInRoomType(53))
         {
            if(m_textWinDesc)
            {
               this.m_textWinDesc.text = "竞技积分";
            }
            this.showFairRaceScore(CompeteViewControl.getInstance().winerId,CompeteViewControl.getInstance().winerScore,CompeteViewControl.getInstance().winerAdd,CompeteViewControl.getInstance().loserId,CompeteViewControl.getInstance().loserScore,CompeteViewControl.getInstance().loserAdd);
         }
         else if(m_textWinDesc)
         {
            this.m_textWinDesc.text = "决斗值";
         }
      }
      
      public function showFairRaceScore(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int) : void
      {
         if(this.m_data.playerData.id == param1)
         {
            this.m_textWinCount.text = param2 + "(" + param3 + ")";
         }
         else if(this.m_data.playerData.id == param4)
         {
            this.m_textWinCount.text = param5 + "(" + param6 + ")";
         }
      }
      
      private function showData(param1:CompeteEvaluatePlayerItemData) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         m_data = param1;
         this.m_textPlayerName.update(param1.playerData);
         if(param1.playerData.id != GameData.g_id)
         {
            this.m_textPlayerName.textField.mouseEnabled = true;
            this.m_textPlayerName.textField.selectable = false;
            this.m_textPlayerName.textField.addEventListener("click",onShowOption);
            if(GameData.g_friendList.getValue(param1.playerData.name))
            {
               m_btnFriend.visible = false;
            }
            else
            {
               m_btnFriend.visible = true;
            }
            m_btnFriend.addEventListener("click",onFriend);
         }
         else
         {
            this.m_textPlayerName.textField.mouseEnabled = false;
            this.m_textPlayerName.textField.selectable = false;
            this.m_textPlayerName.textField.removeEventListener("click",onShowOption);
            m_btnFriend.visible = false;
            m_btnFriend.removeEventListener("click",onFriend);
         }
         this.m_playerFashion.reset(param1.playerData);
         if(m_type == 2)
         {
            _loc4_ = 2;
            _loc2_ = 5;
         }
         else
         {
            _loc4_ = 0;
            _loc2_ = 4;
         }
         var _loc3_:int = this.m_timeCount;
         _loc5_ = _loc4_;
         while(_loc5_ < _loc2_)
         {
            if(_loc3_ < this.timeArr[_loc5_])
            {
               this.showItem(_loc5_,param1,false,_loc3_);
               _loc3_ = 0;
               break;
            }
            _loc3_ -= this.timeArr[_loc5_];
            this.showItem(_loc5_,param1);
            _loc5_++;
         }
         if(_loc5_ == _loc2_)
         {
            this.m_isOver = true;
         }
      }
      
      private function showItem(param1:int, param2:CompeteEvaluatePlayerItemData, param3:Boolean = true, param4:int = 0) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:String = "";
         if(param3)
         {
            switch(param1)
            {
               case 0:
                  this.m_textDoubleHit.visible = true;
                  this.m_textDoubleHit.text = param2.doubleHitNum.toString();
                  break;
               case 1:
                  this.m_textHurtCount.visible = true;
                  this.m_textHurtCount.text = param2.hurtNum.toString();
                  break;
               case 2:
                  this.m_textWinCount.visible = true;
                  if(param2.duelValue > 0)
                  {
                     this.m_textWinCount.text = param2.duelValue.toString() + "(" + param2.PKKingChange + ")";
                  }
                  else
                  {
                     this.m_textWinCount.text = param2.winCount.toString();
                  }
                  break;
               case 3:
                  this.m_textCompeteExp.visible = true;
                  updateExpTxt(param2);
                  this.showExpValue(param2.totalExp + param2.extraExp,param2);
                  break;
               case 4:
                  this.showAllIcon();
            }
         }
         else
         {
            switch(param1)
            {
               case 0:
                  _loc6_ = param2.doubleHitNum;
                  break;
               case 1:
                  _loc6_ = param2.hurtNum;
                  break;
               case 2:
                  if(param2.duelValue > 0)
                  {
                     _loc6_ = param2.duelValue;
                  }
                  else
                  {
                     _loc6_ = param2.winCount;
                  }
                  break;
               case 3:
                  _loc6_ = param2.totalExp + param2.extraExp;
            }
            if(_loc6_ > this.speed[param1])
            {
               _loc5_ = _loc6_ * param4 / this.timeArr[param1];
            }
            else
            {
               _loc5_ = this.speed[param1] * param4 / this.timeArr[param1];
            }
            if(_loc5_ > _loc6_)
            {
               _loc5_ = _loc6_;
            }
            switch(param1)
            {
               case 0:
                  this.m_textDoubleHit.visible = true;
                  this.m_textDoubleHit.text = _loc5_.toString();
                  break;
               case 1:
                  this.m_textHurtCount.visible = true;
                  this.m_textHurtCount.text = _loc5_.toString();
                  break;
               case 2:
                  this.m_textWinCount.visible = true;
                  this.m_textWinCount.text = _loc5_.toString();
                  break;
               case 3:
                  this.m_textCompeteExp.visible = true;
                  updateExpTxt(param2);
                  this.showExpValue(_loc5_,param2);
                  break;
               case 4:
                  this.showAllIcon();
            }
         }
         showWarSoulList();
      }
      
      private function updateExpTxt(param1:CompeteEvaluatePlayerItemData) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = "";
         var _loc4_:GodCampBlessDataControl = GodCampBlessDataControl.getInstance();
         if(param1.extraExp > 0)
         {
            _loc6_ = "<font color=\'#00ff00\' size=\'13\'>(+" + param1.extraExp + "</font>";
         }
         if(_loc4_.checkHaveBuff(3) && param1.totalExp > 0 && param1.playerData.id == GameData.me.id)
         {
            _loc2_ = GodCampBlessDataControl.getInstance().getBuffExtraReward(3);
            _loc3_ = int(m_index > 0 ? _loc2_[0] : _loc2_[1]);
            _loc5_ = "<font color=\'#00ffff\' size=\'13\'> +" + _loc3_ + ")</font>";
            this.m_textCompeteExp.htmlText = (param1.totalExp - _loc3_).toString() + _loc6_ + _loc5_;
         }
         else
         {
            this.m_textCompeteExp.htmlText = param1.totalExp.toString() + _loc6_;
         }
      }
      
      private function showAllIcon() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc1_:String = null;
         if(this.m_mcPK2Icon)
         {
            _loc2_ = this.m_data.iconArr;
            if(_loc2_)
            {
               this.m_mcPK2Icon.visible = true;
               _loc3_ = 0;
               while(_loc3_ < this.m_mcPK2IconMcVec.length)
               {
                  if(_loc2_[_loc3_] && int(_loc2_[_loc3_]) > 0)
                  {
                     _loc4_ = PK2Control.getIconDescById(int(_loc2_[_loc3_]));
                     _loc1_ = PK2Control.getPictureById(int(_loc2_[_loc3_]));
                     m_mcPK2IconMcVec[_loc3_].visible = true;
                     m_PK2IconVec[_loc3_].getBitmapDataByStr(_loc1_);
                     m_mcPK2IconMcVec[_loc3_].tipContent = _loc4_;
                  }
                  else
                  {
                     m_mcPK2IconMcVec[_loc3_].visible = false;
                  }
                  _loc3_++;
               }
            }
            else
            {
               this.m_mcPK2Icon.visible = false;
            }
         }
      }
      
      private function hideAllIcon() : void
      {
         if(this.m_mcPK2Icon)
         {
            this.m_mcPK2Icon.visible = false;
         }
      }
      
      private function showExpValue(param1:int, param2:CompeteEvaluatePlayerItemData) : void
      {
         var _loc3_:int = 0;
         var _loc12_:int = int(param2.playerData.competeExp);
         var _loc5_:int = int(param2.playerData.competeLevel);
         var _loc6_:int = param2.extraExp + param2.totalExp;
         while(_loc6_ > 0)
         {
            if(_loc12_ < _loc6_ || _loc5_ < 1)
            {
               _loc6_ -= _loc12_;
               _loc5_--;
               _loc12_ = CompeteLevelDataControl.getInstance().getLevelExp(_loc5_);
            }
            else
            {
               _loc12_ -= _loc6_;
               _loc6_ = 0;
               if(_loc5_ < 1)
               {
                  _loc5_ = 1;
               }
            }
         }
         m_origionCompeteLevel = _loc5_;
         m_origionCompeteExp = _loc12_;
         m_mcExpBar.visible = true;
         m_textCompeteLevel.visible = true;
         m_textExpNum.visible = true;
         m_mcCompeteLevelIcon.visible = true;
         var _loc7_:int = param1;
         var _loc9_:int = m_origionCompeteExp;
         var _loc10_:int = m_origionCompeteLevel;
         while(_loc7_ > 0)
         {
            _loc3_ = CompeteLevelDataControl.getInstance().getLevelExp(_loc10_);
            if(_loc10_ == 100)
            {
               _loc7_ = 0;
               _loc9_ = _loc3_;
            }
            else if(_loc3_ > _loc7_ + _loc9_)
            {
               _loc9_ += _loc7_;
               _loc7_ = 0;
            }
            else
            {
               _loc7_ -= _loc3_ - _loc9_;
               _loc9_ = 0;
               _loc10_++;
            }
         }
         _loc3_ = CompeteLevelDataControl.getInstance().getLevelExp(_loc10_);
         var _loc8_:int = _loc9_;
         var _loc4_:Number = _loc10_;
         var _loc11_:String = "";
         if(_loc10_ != this.m_origionCompeteLevel)
         {
            _loc11_ = "↑";
         }
         this.m_textCompeteLevel.text = "Lv" + _loc4_ + " " + _loc11_;
         m_mcCompeteLevelIcon.getBitmapDataByStr(CompeteLevelDataControl.getInstance().getLevelIcon(_loc4_));
         this.m_textExpNum.text = _loc8_ + "/" + _loc3_;
         var _loc13_:int = 100 * _loc8_ / _loc3_;
         if(_loc13_ > 100)
         {
            _loc13_ = 100;
         }
         else if(_loc13_ < 1)
         {
            _loc13_ = 1;
         }
         this.m_mcExpBar.gotoAndStop(_loc13_);
      }
      
      public function get animationOver() : Boolean
      {
         return this.m_isOver;
      }
      
      public function getFatherMC(param1:MovieClip, param2:MovieClip) : void
      {
         m_duelMC = param1;
         m_winNumMC = param2;
      }
   }
}

