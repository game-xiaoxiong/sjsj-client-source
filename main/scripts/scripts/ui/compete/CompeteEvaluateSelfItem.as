package ui.compete
{
   import control.CompeteLevelDataControl;
   import control.compete.CompeteModule;
   import control.load.ResetBitmap;
   import data.GameData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import render.role.PlayerFashion;
   import ui.commonComponent.CommonProgressBar;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   import wx.core.UIComponent;
   
   public class CompeteEvaluateSelfItem extends CommonSubUI
   {
      
      private var m_playerHolder:MovieClip;
      
      private var m_playerFashion:PlayerFashion;
      
      private var m_txtKillNum:F_label;
      
      private var m_txtDieNum:F_label;
      
      private var m_mcExpProgress:CommonProgressBar;
      
      private var m_origionCompeteLevel:int;
      
      private var m_origionCompeteExp:int;
      
      private var m_mcCompeteLevelIcon:ResetBitmap;
      
      private var m_textCompeteLevel:F_label;
      
      private var m_textCompeteExp:F_label;
      
      private var m_mcDamageProgress:CommonProgressBar;
      
      public function CompeteEvaluateSelfItem(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
         m_playerHolder = m_content["fla_mcPlayerHolder"] as MovieClip;
         m_playerFashion = new PlayerFashion();
         m_playerFashion.setNationIconPosition(-49,-65);
         m_playerFashion.renderBackground(false);
         m_playerHolder.addChild(m_playerFashion);
         m_mcCompeteLevelIcon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcCompeteLevelIcon"] as MovieClip,m_mcCompeteLevelIcon);
         m_mcExpProgress = new CommonProgressBar(m_content["fla_mcExpBar"],m_parentPanel,0);
         m_mcDamageProgress = new CommonProgressBar(m_content["fla_mcDamage"],m_parentPanel,0);
         m_mcExpProgress.initProgressBar(-109,0);
         m_mcDamageProgress.initProgressBar(-109,0);
         m_textCompeteExp = new F_label(m_content["fla_textCompeteExp"]);
         m_textCompeteLevel = new F_label(m_content["fla_textCompeteLevel"]);
         m_txtKillNum = new F_label(m_content["fla_txtKillNum"]);
         m_txtDieNum = new F_label(m_content["fla_txtDieNum"]);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Array = CompeteModule.getInstance().competeEvaluateData.playerArr;
         for each(var _loc3_:CompeteEvaluatePlayerItemData in _loc2_)
         {
            if(_loc3_.playerData.id == GameData.me.id)
            {
               showExpValue(_loc3_.totalExp + _loc3_.extraExp,_loc3_);
               m_playerFashion.reset(_loc3_.playerData);
               m_txtKillNum.text = _loc3_.killCount.toString() + "杀";
               m_txtDieNum.text = _loc3_.dieNum.toString() + "死";
               _loc1_ = CompeteModule.getInstance().competeEvaluateData.getMaxDamage();
               m_mcDamageProgress.startTweenTo(_loc3_.totalDamage,_loc1_);
            }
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
         m_mcExpProgress.startTweenTo(_loc8_,_loc3_);
         var _loc13_:String = "";
         if(param2.totalExp > 0)
         {
            this.m_textCompeteExp.visible = true;
            if(param2.extraExp > 0)
            {
               _loc13_ = "<font color=\'#00ff00\'>(+" + param2.extraExp + ")</font>";
            }
         }
         else
         {
            this.m_textCompeteExp.visible = false;
         }
         this.m_textCompeteExp.htmlText = param2.totalExp.toString() + _loc13_;
      }
   }
}

