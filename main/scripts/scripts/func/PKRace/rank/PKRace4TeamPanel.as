package func.PKRace.rank
{
   import data.GameData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.PKRace.PKRaceControl;
   import net.protocol.pkWheel.Send;
   import ui.prompt.PromptControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.DateManage;
   
   public class PKRace4TeamPanel extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_playerVec:Vector.<F_label>;
      
      private var m_guessVec:Vector.<PKRaceGuessGrid>;
      
      private var m_enterVec:Vector.<SimpleButton>;
      
      private var m_tipsVec:Vector.<F_itemTip>;
      
      private var m_page:int = 10;
      
      private var m_timeVec:Vector.<F_label>;
      
      private var m_timeNum:int = 4;
      
      private var m_list:Array = [];
      
      public function PKRace4TeamPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc2_:F_label = null;
         var _loc3_:PKRaceGuessGrid = null;
         var _loc7_:SimpleButton = null;
         var _loc1_:F_itemTip = null;
         var _loc5_:int = 0;
         var _loc4_:F_label = null;
         var _loc6_:int = 0;
         m_playerVec = new Vector.<F_label>();
         m_guessVec = new Vector.<PKRaceGuessGrid>();
         m_enterVec = new Vector.<SimpleButton>();
         m_tipsVec = new Vector.<F_itemTip>();
         _loc5_ = 1;
         while(_loc5_ <= m_page)
         {
            if(m_content["fla_txtName" + _loc5_])
            {
               _loc2_ = new F_label(m_content["fla_txtName" + _loc5_]["fla_txtName"] as TextField);
               m_playerVec.push(_loc2_);
               _loc2_.textField.mouseEnabled = true;
               _loc2_.textField.selectable = false;
               _loc2_.textField.addEventListener("click",onShowOption);
            }
            else
            {
               m_playerVec.push(null);
            }
            if(m_content["fla_mcWin" + _loc5_])
            {
               _loc3_ = new PKRaceGuessGrid(m_content["fla_mcWin" + _loc5_]);
               m_guessVec.push(_loc3_);
            }
            else
            {
               m_guessVec.push(null);
            }
            if(m_content["fla_btnEnter_" + _loc5_])
            {
               _loc7_ = m_content["fla_btnEnter_" + _loc5_] as SimpleButton;
               _loc7_.addEventListener("click",onEnterClick);
               m_enterVec.push(_loc7_);
               _loc1_ = new F_itemTip(_loc7_);
               _loc1_.tipWidth = 110;
               _loc1_.tipContent = "观战人数：1/10";
               m_tipsVec.push(_loc1_);
            }
            _loc5_++;
         }
         m_timeVec = new Vector.<F_label>();
         _loc6_ = 0;
         while(_loc6_ < m_timeNum)
         {
            _loc4_ = new F_label(m_content["fla_txtTime" + (_loc6_ * 2 + 1)] as TextField);
            m_timeVec.push(_loc4_);
            _loc6_++;
         }
      }
      
      private function onShowOption(param1:MouseEvent) : void
      {
         var _loc2_:int = 100;
      }
      
      private function onEnterClick(param1:MouseEvent) : void
      {
         var _loc3_:Array = (param1.target.name as String).split("_");
         var _loc2_:int = int(_loc3_[2]);
         if(checkEnter(_loc2_))
         {
            Send.sendEnterSpectate(1,_loc2_);
         }
      }
      
      private function checkEnter(param1:int) : Boolean
      {
         var _loc2_:int = DateManage.getInstance().getTime().time / 1000;
         if(m_list[param1 - 1][2] > _loc2_)
         {
            PromptControl.getInstance().autoDestroyText("战斗还未开始");
            return false;
         }
         return true;
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         m_list = PKRaceControl.getInstance().finalList;
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            if(m_playerVec[_loc1_])
            {
               m_playerVec[_loc1_].htmlText = getPlayerLink(m_list[_loc1_][1],m_list[_loc1_][0]);
            }
            if(m_guessVec[_loc1_])
            {
               m_guessVec[_loc1_].setData(m_list[_loc1_],_loc1_ + 1,1);
            }
            _loc1_++;
         }
         _loc2_ = 0;
         while(_loc2_ < m_timeNum)
         {
            if(_loc2_ == 3)
            {
               m_timeVec[_loc2_].text = getTimeStr(m_list[9][2]);
            }
            else
            {
               m_timeVec[_loc2_].text = getTimeStr(m_list[_loc2_ * 2 + 1][2]);
            }
            _loc2_++;
         }
         updateAudience();
      }
      
      private function updateAudience() : void
      {
         var _loc3_:* = null;
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_tipsVec.length)
         {
            if(_loc2_ == 3)
            {
               _loc1_ = m_list[_loc2_ * 2 + 1];
            }
            else
            {
               _loc1_ = m_list[_loc2_ * 2];
            }
            _loc4_ = DateManage.getInstance().getTime().time / 1000;
            m_enterVec[_loc2_].visible = _loc1_[7] != 2;
            m_tipsVec[_loc2_].tipContent = "观战人数：" + _loc1_[6] + "/20";
            _loc2_++;
         }
      }
      
      private function getPlayerLink(param1:String, param2:int) : String
      {
         if(GameData.me.id == param2)
         {
            return "<font color=\'#ffff00\'>" + param1 + "</font>";
         }
         return "<font color=\'#ffffff\'>" + param1 + "</font>";
      }
      
      private function getTimeStr(param1:int) : String
      {
         var _loc2_:Date = new Date(param1 * 1000);
         var _loc5_:String = "";
         var _loc3_:String = _loc2_.getMinutes().toString();
         if(_loc2_.getMinutes() == 0)
         {
            _loc3_ = "00";
         }
         var _loc4_:String = _loc2_.getSeconds().toString();
         if(_loc2_.getSeconds() == 0)
         {
            _loc4_ = "00";
         }
         return _loc2_.getHours() + ":" + _loc3_ + ":" + _loc4_;
      }
   }
}

