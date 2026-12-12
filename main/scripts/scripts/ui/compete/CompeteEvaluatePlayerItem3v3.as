package ui.compete
{
   import control.compete.CompeteModule;
   import control.load.ResetBitmap;
   import control.room.PK2Control;
   import control.room.PK2KillCount;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonProgressBar;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import uiComponent.tip.F_itemTip;
   import wx.core.UIComponent;
   
   public class CompeteEvaluatePlayerItem3v3 extends CommonSubUI
   {
      
      private var m_grid:F_absGrid;
      
      private var m_txtlevel:F_label;
      
      private var m_txtPlayerName:F_playerName;
      
      private var m_txtSoulName:F_label;
      
      private var m_txtKillNum:F_label;
      
      private var m_txtDieNum:F_label;
      
      private var m_progressDamage:CommonProgressBar;
      
      private var m_mcPK2Icon:MovieClip;
      
      private var m_PK2IconVec:Vector.<ResetBitmap>;
      
      private var m_mcPK2IconMcVec:Vector.<F_itemTip>;
      
      private var m_mcMe:MovieClip;
      
      public function CompeteEvaluatePlayerItem3v3(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         var _loc5_:int = 0;
         var _loc4_:ResetBitmap = null;
         super(param1,param2,param3);
         m_grid = new F_absGrid(0,m_content["fla_gridAvatar"]);
         m_grid.tipEnabled = false;
         m_txtlevel = new F_label(m_content["fla_txtLevel"]);
         m_txtDieNum = new F_label(m_content["fla_txtNumDie"]);
         m_txtKillNum = new F_label(m_content["fla_txtNumKill"]);
         m_txtPlayerName = new F_playerName(m_content["fla_txtPlayerName"]);
         m_txtSoulName = new F_label(m_content["fla_txtSoulName"]);
         m_progressDamage = new CommonProgressBar(m_content["fla_mcDamage"],m_parentPanel,0);
         m_progressDamage.initProgressBar(-109,0);
         m_mcPK2Icon = m_content["fla_mcPk2Icon"];
         m_mcMe = m_content["fla_mcMe"];
         m_mcMe.visible = true;
         m_mcMe.stop();
         if(m_mcPK2Icon)
         {
            m_PK2IconVec = new Vector.<ResetBitmap>();
            m_mcPK2IconMcVec = new Vector.<F_itemTip>();
            _loc5_ = 1;
            while(_loc5_ <= 3)
            {
               m_mcPK2IconMcVec.push(new F_itemTip(m_mcPK2Icon["fla_mcPk2Icon" + _loc5_]));
               _loc4_ = new ResetBitmap();
               (m_mcPK2Icon["fla_mcPk2Icon" + _loc5_] as MovieClip).addChild(_loc4_);
               m_PK2IconVec.push(_loc4_);
               _loc5_++;
            }
         }
      }
      
      private function showAllIcon(param1:CompeteEvaluatePlayerItemData) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:String = null;
         if(this.m_mcPK2Icon)
         {
            _loc3_ = param1.iconArr;
            if(_loc3_)
            {
               this.m_mcPK2Icon.visible = true;
               _loc4_ = 0;
               while(_loc4_ < this.m_mcPK2IconMcVec.length)
               {
                  if(_loc3_[_loc4_] && int(_loc3_[_loc4_]) > 0)
                  {
                     _loc5_ = PK2Control.getIconDescById(int(_loc3_[_loc4_]));
                     _loc2_ = PK2Control.getPictureById(int(_loc3_[_loc4_]));
                     m_mcPK2IconMcVec[_loc4_].visible = true;
                     m_PK2IconVec[_loc4_].getBitmapDataByStr(_loc2_);
                     m_mcPK2IconMcVec[_loc4_].tipContent = _loc5_;
                  }
                  else
                  {
                     m_mcPK2IconMcVec[_loc4_].visible = false;
                  }
                  _loc4_++;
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
      
      private function getMaxDamage() : int
      {
         return CompeteModule.getInstance().competeEvaluateData.getMaxDamage();
      }
      
      public function resetUI() : void
      {
         m_grid.removeIcon();
         m_txtlevel.text = "";
         m_txtDieNum.text = "";
         m_txtKillNum.text = "";
         m_txtPlayerName.visible = false;
         m_txtPlayerName.text = "";
         m_txtSoulName.text = "无名之辈";
         m_progressDamage.reset();
         m_mcMe.visible = false;
         hideAllIcon();
      }
      
      public function update() : void
      {
         var _loc1_:CompeteEvaluatePlayerItemData = null;
         if(m_uiIndex > 3)
         {
            _loc1_ = CompeteModule.getInstance().competeEvaluateData.getLoserById(m_uiIndex - 1 - 3);
         }
         else
         {
            _loc1_ = CompeteModule.getInstance().competeEvaluateData.getWinnerById(m_uiIndex - 1);
         }
         if(_loc1_)
         {
            updateByData(_loc1_);
            showAllIcon(_loc1_);
         }
         else
         {
            resetUI();
            hideAllIcon();
         }
      }
      
      private function updateByData(param1:CompeteEvaluatePlayerItemData) : void
      {
         var _loc2_:PropBaseData = GameData.g_propList.getProp(param1.playerData.soulID);
         m_grid.addOrUpdateIcon(_loc2_);
         m_txtlevel.text = "Lv." + param1.playerData.level.toString();
         var _loc3_:int = int(param1.playerData.objId);
         var _loc4_:PK2KillCount = PK2Control.getInstance().getKillCountByObjId(_loc3_);
         m_txtDieNum.text = _loc4_.deadCount.toString() + "死";
         m_txtKillNum.text = _loc4_.killTotal.toString() + "杀";
         m_txtPlayerName.visible = true;
         m_txtPlayerName.update(param1.playerData);
         m_txtSoulName.text = param1.playerData.soulName;
         m_progressDamage.startTweenTo(_loc4_.totalDamage,getMaxDamage());
         if(param1.playerData.id != GameData.g_id)
         {
            this.m_txtPlayerName.textField.mouseEnabled = true;
            this.m_txtPlayerName.textField.selectable = false;
            m_mcMe.visible = false;
         }
         else
         {
            m_mcMe.visible = true;
            if(m_uiIndex > 3)
            {
               m_mcMe.gotoAndStop(2);
            }
            else
            {
               m_mcMe.gotoAndStop(1);
            }
            this.m_txtPlayerName.textField.mouseEnabled = false;
            this.m_txtPlayerName.textField.selectable = false;
         }
      }
      
      protected function onShowOption(param1:MouseEvent) : void
      {
      }
   }
}

