package func.traveler.wash
{
   import data.soul.SoulModel;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.traveler.TravelerControll;
   import net.protocol.traveler.TravelerSend;
   import ui.prompt.PromptControl;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.group.F_numGroup;
   import uiComponent.text.F_label;
   
   public class TravelerAttrItem
   {
      
      private var m_content:MovieClip;
      
      private var _num:int = 3;
      
      private var m_AttrItems:Vector.<TravelerAttrListItem>;
      
      private var m_skillItems:Vector.<TravelerSkillListItem>;
      
      private var m_saveBtn:SimpleButton;
      
      private var m_combatEff:F_numGroup;
      
      private var m_txtSkill:F_label;
      
      private var m_checkBoxList:F_checkBoxGroup;
      
      public function TravelerAttrItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_AttrItems = new Vector.<TravelerAttrListItem>();
         _loc1_ = 1;
         while(_loc1_ <= _num)
         {
            m_AttrItems.push(new TravelerAttrListItem(m_content["fla_attrProgress" + _loc1_] as MovieClip,_loc1_,false));
            _loc1_++;
         }
         m_saveBtn = m_content["fla_saveBtn"] as SimpleButton;
         m_saveBtn.addEventListener("click",onSaveClick);
         m_txtSkill = new F_label(m_content["fla_skillTxt"] as TextField);
      }
      
      private function onSaveClick(param1:MouseEvent) : void
      {
         if(!TravelerControll.instance.checkCanSaveWash())
         {
            PromptControl.getInstance().autoDestroyText("当前还没有洗炼数据");
            return;
         }
         TravelerSend.sendTravelerWash(2);
      }
      
      private function compare(param1:Array, param2:Array) : int
      {
         if(param2[1] < 10000 && param1[1] < 10000)
         {
            return param2[0] - param1[0];
         }
         return param2[1] - param1[1];
      }
      
      private function compareSkill(param1:Array, param2:Array) : int
      {
         return param2[0] - param1[0];
      }
      
      public function refresh() : void
      {
         var _loc4_:int = 0;
         TravelerControll.instance.checkNewCurBallLockAttr();
         var _loc1_:Array = SoulModel.getInstance().curShowSoul.ball.travelerBaseList;
         var _loc2_:Array = SoulModel.getInstance().curShowSoul.ball.travelerSkillList;
         _loc1_.sort(compare);
         _loc2_.sort(compareSkill);
         var _loc3_:String = "";
         _loc4_ = 1;
         while(_loc4_ <= _num)
         {
            if(_loc1_[_loc4_ - 1])
            {
               m_AttrItems[_loc4_ - 1].resetData(_loc1_[_loc4_ - 1][0],_loc1_[_loc4_ - 1][1]);
            }
            if(_loc2_[_loc4_ - 1])
            {
               if(_loc2_[_loc4_ - 1][1] > 0)
               {
                  _loc3_ = _loc3_ + TravelerControll.instance.getSkillDesc(_loc2_[_loc4_ - 1][0],_loc2_[_loc4_ - 1][1]) + "\n";
               }
            }
            _loc4_++;
         }
         m_txtSkill.text = _loc3_;
      }
      
      public function addAllEventListener() : void
      {
      }
      
      public function removeAllEventListener() : void
      {
      }
   }
}

