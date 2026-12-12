package func.newOrbment
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NewOrbmentStoneItem
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_txtName:F_label;
      
      private var m_mcPointItems:Vector.<NewOrbmentPointItem>;
      
      private var m_icon:F_absGrid;
      
      private var m_btnUpgrade:F_button;
      
      private var m_btnResolve:F_button;
      
      private var showReslove:int = 0;
      
      private var m_stone:OneOrbmentStone;
      
      public function NewOrbmentStoneItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_mcPointItems = new Vector.<NewOrbmentPointItem>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_mcPointItems.push(new NewOrbmentPointItem(m_content["fla_mcGainPoint" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_txtName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_icon = new F_absGrid(0,m_content["fla_mcStoneGrid"] as MovieClip);
         m_btnUpgrade = new F_button(m_content["fla_btnLevelUp"] as SimpleButton);
         m_btnResolve = new F_button(m_content["fla_btnResolve"] as SimpleButton);
         if(m_btnUpgrade)
         {
            m_btnUpgrade.visible = false;
         }
         if(m_btnResolve)
         {
            m_btnResolve.visible = false;
         }
      }
      
      public function showResloveBtn() : void
      {
         showReslove = 1;
         m_btnResolve.visible = true;
      }
      
      private function onResolve(param1:MouseEvent) : void
      {
         if(m_id > 8000)
         {
            PromptControl.getInstance().autoDestroyText("高级星魂石无法分解");
            return;
         }
         if(m_stone.level > 4)
         {
            PromptControl.getInstance().autoDestroyText("5级星魂石无法分解");
            return;
         }
         NewOrbmentControl.getInstance().setResolve(m_id);
      }
      
      public function resetData(param1:int = 0) : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         m_id = param1;
         var _loc7_:PropBaseData = GameData.g_propList.getProp(m_id);
         m_stone = OrbmentConfig.getInstance().getStoneById(m_id);
         var _loc6_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(m_id + 1);
         var _loc5_:int = int(m_mcPointItems.length);
         if(_loc7_ && m_stone)
         {
            if(_loc6_)
            {
               m_btnUpgrade.visible = true;
            }
            else
            {
               m_btnUpgrade.visible = false;
            }
            m_btnUpgrade.visible = true;
            _loc7_.curHeapNum = OrbmentModule.getInstance().getItemNum(m_id);
            m_txtName.text = _loc7_.name;
            _loc4_ = 0;
            while(_loc4_ < _loc5_)
            {
               _loc3_ = m_stone.getAttrObjectByIndex(_loc4_);
               m_mcPointItems[_loc4_].type = _loc3_.color;
               m_mcPointItems[_loc4_].count = _loc3_.count;
               if(_loc3_.count > 0)
               {
                  _loc2_++;
               }
               _loc4_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               m_mcPointItems[_loc4_].x = (_loc5_ - _loc2_ + (_loc4_ << 1)) * 22 - 2;
               _loc4_++;
            }
            if(showReslove == 1)
            {
               m_btnResolve.visible = true;
               m_btnUpgrade.visible = false;
            }
            else
            {
               m_btnResolve.visible = false;
               m_btnUpgrade.visible = true;
            }
         }
         else
         {
            m_btnUpgrade.visible = false;
            m_content.buttonMode = false;
            m_btnResolve.visible = false;
            m_txtName.text = "";
            _loc4_ = 0;
            while(_loc4_ < _loc5_)
            {
               m_mcPointItems[_loc4_].count = 0;
               _loc4_++;
            }
         }
         m_icon.addOrUpdateIcon(_loc7_);
         if(NewOrbmentControl.getInstance().panelData.upgradeSelected == m_id && m_id != 0)
         {
            this.select = true;
         }
         else
         {
            this.select = false;
         }
      }
      
      public function set select(param1:Boolean) : void
      {
         var _loc2_:OneOrbmentStone = null;
         if(param1)
         {
            _loc2_ = OrbmentConfig.getInstance().getStoneById(m_id);
            if(_loc2_)
            {
               NewOrbmentControl.getInstance().panelData.description = _loc2_.describe;
            }
         }
      }
      
      public function addAllListener() : void
      {
         m_btnUpgrade.addEventListener("click",onUpgrade);
         m_content.addEventListener("mouseOver",onClickPanel);
         m_btnResolve.addEventListener("click",onResolve);
      }
      
      public function removeAllListener() : void
      {
         m_btnUpgrade.removeEventListener("click",onUpgrade);
         m_content.removeEventListener("mouseOver",onClickPanel);
         m_btnResolve.removeEventListener("click",onResolve);
      }
      
      private function onClickPanel(param1:MouseEvent) : void
      {
         NewOrbmentControl.getInstance().chooseItem(13,m_id);
      }
      
      private function onUpgrade(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:OneOrbmentSynth = OrbmentConfig.getInstance().getSynthDataByTargetId(m_id + 1);
         if(_loc2_)
         {
            NewOrbmentControl.getInstance().openSynthPanel(m_id + 1);
            OrbmentModule.getInstance().orbmentUseWay = 3;
            return;
         }
         PromptControl.getInstance().autoDestroyText("星魂石已经是满级的");
      }
   }
}

