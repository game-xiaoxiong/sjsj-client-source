package func.newOrbment
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import func.newOrbment.levelUp.NewOrbmentLevelUpCost;
   import func.orbment.OneOrbmentStone;
   import func.orbment.OneOrbmentSynth;
   import func.orbment.OrbmentConfig;
   import func.orbment.OrbmentModule;
   import net.protocol.orbment.Send;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class NewOrbmentResolveItemPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_txtName:F_label;
      
      private var m_mcPointItems:Vector.<NewOrbmentLevelUpCost>;
      
      private var m_icon:F_absGrid;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      private var m_selectIndex:int = 0;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_prop:F_absGrid;
      
      private var m_txtNum:F_label;
      
      private var m_txtTimes:F_label;
      
      private var m_btnBuy:F_button;
      
      private var m_btnResolve:F_button;
      
      private var m_id:int;
      
      private var m_currentSynth:OneOrbmentSynth;
      
      public function NewOrbmentResolveItemPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         m_mcPointItems = new Vector.<NewOrbmentLevelUpCost>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            m_mcPointItems.push(new NewOrbmentLevelUpCost(m_content["fla_mcCost" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_txtName = new F_label(m_content["fla_textStoneName"] as TextField);
         m_txtName.text = "";
         m_icon = new F_absGrid(0,m_content["fla_mcSelectStone"] as MovieClip);
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_checkboxGroup.pushCheckBoxMc(m_content["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         m_mc1 = m_content["fla_mc1"] as MovieClip;
         m_mc1.gotoAndStop(1);
         m_mc2 = m_content["fla_mc2"] as MovieClip;
         m_mc2.gotoAndStop(1);
         m_prop = new F_absGrid(0,m_content["fla_Prop"] as MovieClip);
         m_prop.addOrUpdateIconByPropId(18291);
         m_txtNum = new F_label(m_content["fla_textNum"] as TextField);
         m_prop.visible = false;
         m_txtNum.visible = false;
         m_txtTimes = new F_label(m_content["fla_textTimes"] as TextField);
         m_btnBuy = new F_button(m_content["fla_btnBuyProp"] as SimpleButton);
         m_btnResolve = new F_button(m_content["fla_btnResolve"] as SimpleButton);
         m_btnBuy.addEventListener("click",onBuyProp);
         m_btnResolve.addEventListener("click",onResolve);
      }
      
      private function onBuyProp(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
      }
      
      private function onResolve(param1:MouseEvent) : void
      {
         if(m_id == 0)
         {
            PromptControl.getInstance().autoDestroyText("没有星魂石");
            return;
         }
         if(m_selectIndex == 0)
         {
            PromptControl.getInstance().autoDestroyText("没有选择分解方式");
            return;
         }
         Send.requestSoulOrbmentResolve(m_currentSynth.id,m_selectIndex);
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         if(m_id == 0)
         {
            PromptControl.getInstance().autoDestroyText("没有星魂石");
            return;
         }
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(m_selectIndex != _loc2_)
         {
            m_selectIndex = _loc2_;
         }
         m_checkboxGroup.selectItem(m_selectIndex);
         if(m_selectIndex == 1)
         {
            m_mc1.gotoAndStop(2);
            m_mc2.gotoAndStop(1);
            m_prop.visible = false;
            m_txtNum.visible = false;
         }
         else
         {
            m_mc1.gotoAndStop(1);
            m_mc2.gotoAndStop(2);
            m_prop.visible = true;
            m_txtNum.visible = true;
         }
      }
      
      public function refresh() : void
      {
         if(m_content)
         {
            m_txtTimes.text = "本周剩余分解次数：" + (10 - OrbmentModule.Orbment__resolveTimes) + "/10";
         }
      }
      
      public function resetData(param1:int = 0) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:int = 0;
         m_id = param1;
         m_prop.visible = false;
         m_txtNum.visible = false;
         m_selectIndex = 0;
         m_mc1.gotoAndStop(1);
         m_mc2.gotoAndStop(1);
         m_checkboxGroup.cleanSelected();
         var _loc7_:PropBaseData = GameData.g_propList.getProp(m_id);
         var _loc2_:OneOrbmentStone = OrbmentConfig.getInstance().getStoneById(m_id);
         _loc7_.curHeapNum = OrbmentModule.getInstance().getItemNum(m_id);
         m_icon.addOrUpdateIcon(_loc7_);
         m_txtName.text = _loc7_.name;
         var _loc6_:int = int(m_mcPointItems.length);
         m_currentSynth = OrbmentConfig.getInstance().getSynthDataByTargetId(m_id);
         if(m_currentSynth && _loc2_)
         {
            _loc4_ = 0;
            for each(_loc5_ in m_currentSynth.decomposeList)
            {
               if(_loc5_.id % 10 == 0)
               {
                  this.m_mcPointItems[_loc4_].visible = true;
                  this.m_mcPointItems[_loc4_ + 2].visible = true;
                  this.m_mcPointItems[_loc4_].resetData(_loc5_.id,_loc5_.count * 0.6,1);
                  this.m_mcPointItems[_loc4_ + 2].resetData(_loc5_.id,_loc5_.count,1);
                  _loc4_++;
               }
            }
            _loc4_;
            while(_loc4_ < 2)
            {
               this.m_mcPointItems[_loc4_].visible = false;
               this.m_mcPointItems[_loc4_ + 2].visible = false;
               _loc4_++;
            }
         }
         m_txtNum.text = "x " + _loc2_.level;
      }
      
      public function addAllEventListener() : void
      {
      }
      
      public function removeAllEventListener() : void
      {
      }
      
      public function cleanResolve() : void
      {
         var _loc1_:int = 0;
         m_id = 0;
         m_prop.visible = false;
         m_txtNum.visible = false;
         m_selectIndex = 0;
         m_mc1.gotoAndStop(1);
         m_mc2.gotoAndStop(1);
         m_icon.addOrUpdateIcon(null);
         m_checkboxGroup.cleanSelected();
         m_txtNum.text = "x ";
         m_txtName.text = "";
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            this.m_mcPointItems[_loc1_].visible = false;
            _loc1_++;
         }
      }
   }
}

