package func.newOrbment
{
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewOrbmentWakeUpStonePanel extends CommonWindow
   {
      
      private static const ITEM_NUM:int = 10;
      
      private var m_weekUpSkillitemVec:Array;
      
      private var m_stoneSkill:Array;
      
      private var m_maxPage:int;
      
      private var m_curPage:int;
      
      private var m_btnPageUp:SimpleButton;
      
      private var m_btnPageDown:SimpleButton;
      
      private var m_textPage:F_label;
      
      public function NewOrbmentWakeUpStonePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:MovieClip = null;
         var _loc2_:F_label = null;
         var _loc3_:F_label = null;
         var _loc4_:F_absGrid = null;
         super.abs_initChildrenName();
         m_weekUpSkillitemVec = [];
         _loc5_ = 0;
         while(_loc5_ < 10)
         {
            _loc1_ = [];
            _loc6_ = m_mainView["fla_specialWeekItem" + _loc5_];
            _loc2_ = new F_label(m_mainView["fla_specialWeekItem" + _loc5_]["fla_txtSoulName"]);
            _loc3_ = new F_label(m_mainView["fla_specialWeekItem" + _loc5_]["fla_txtStoneName"]);
            _loc4_ = new F_absGrid(0,m_mainView["fla_specialWeekItem" + _loc5_]["fla_mcIcon"]);
            _loc1_.push(_loc6_,_loc2_,_loc3_,_loc4_);
            m_weekUpSkillitemVec.push(_loc1_);
            _loc5_++;
         }
         m_btnPageUp = m_mainView["fla_mcPage"]["fla_btnPageUp"] as SimpleButton;
         m_btnPageDown = m_mainView["fla_mcPage"]["fla_btnPageDown"] as SimpleButton;
         m_textPage = new F_label(m_mainView["fla_mcPage"]["fla_textPage"] as TextField);
         m_curPage = 1;
         m_btnPageUp.addEventListener("click",onPageUp);
         m_btnPageDown.addEventListener("click",onPageDown);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            update();
         }
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            update();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "OrbmentPanel";
         mainViewClass = "Fla_StoneWakeUp_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         update();
      }
      
      override protected function updateWhenHide() : void
      {
         m_curPage = 1;
         super.updateWhenHide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc10_:Array = null;
         var _loc3_:SkillData = null;
         _loc5_ = 0;
         var _loc6_:int = 0;
         _loc3_ = null;
         if(!m_mainView)
         {
            return;
         }
         var _loc9_:Array = GameData.g_goodsList.getAllSoulItems();
         m_stoneSkill = [];
         var _loc1_:String = "";
         var _loc4_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc9_.length)
         {
            _loc8_ = _loc9_[_loc5_];
            if(_loc8_.awakeSkillIdList)
            {
               _loc7_ = 0;
               while(_loc7_ < _loc8_.awakeSkillIdList.length)
               {
                  _loc10_ = [];
                  if(_loc8_.awakeSkillIdList[_loc7_] >= 25100101 && _loc8_.awakeSkillIdList[_loc7_] <= 27000103)
                  {
                     _loc3_ = GameData.g_skillAll.getSkill(_loc8_.awakeSkillIdList[_loc7_]);
                     _loc10_.push(_loc8_.name,_loc3_.id);
                     _loc1_ += _loc8_.name + ",觉醒技能:" + _loc3_.id + "," + _loc3_.name + "|";
                     m_stoneSkill.push(_loc10_);
                  }
                  _loc7_++;
               }
            }
            _loc5_++;
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "wakeUpStone":_loc1_
         });
         ReportLogUtils.send(_loc2_,"receiveNewOrbmentWakeUpStone");
         if(m_stoneSkill)
         {
            m_maxPage = (m_stoneSkill.length + 10 - 1) / 10;
            if(m_maxPage <= 0)
            {
               m_maxPage = 1;
            }
            if(m_curPage > m_maxPage)
            {
               m_curPage = m_maxPage;
            }
            m_textPage.text = m_curPage + "/" + m_maxPage;
            _loc5_ = 0;
            while(_loc5_ < 10)
            {
               if(m_stoneSkill[(m_curPage - 1) * 10 + _loc5_])
               {
                  m_weekUpSkillitemVec[_loc5_][0].visible = true;
                  m_weekUpSkillitemVec[_loc5_][1].text = m_stoneSkill[(m_curPage - 1) * 10 + _loc5_][0];
                  _loc6_ = int(m_stoneSkill[(m_curPage - 1) * 10 + _loc5_][1]);
                  _loc3_ = GameData.g_skillAll.getSkill(_loc6_);
                  m_weekUpSkillitemVec[_loc5_][2].text = _loc3_.name;
                  m_weekUpSkillitemVec[_loc5_][3].addOrUpdateIcon(_loc3_);
               }
               else
               {
                  m_weekUpSkillitemVec[_loc5_][0].visible = false;
               }
               _loc5_++;
            }
         }
      }
   }
}

