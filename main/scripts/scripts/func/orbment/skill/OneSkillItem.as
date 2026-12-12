package func.orbment.skill
{
   import control.load.ResetBitmap;
   import data.GameData;
   import data.skill.SkillData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.orbment.OrbmentAttrItem;
   import func.orbment.OrbmentModule;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.SWFUtils;
   
   public class OneSkillItem
   {
      
      private static const ITEM_COUNT:Array = [[2],[2,3],[1,2,3],[2,3,6,7],[1,2,3,5,6],[1,2,3,5,6,7],[1,2,3,4,5,6,7]];
      
      private static const OFFSET_COUNT:Array = [[1,1],[0,1],[1,1],[0,0],[1,0],[1,0],[0,0]];
      
      private var m_content:MovieClip;
      
      private var m_skillColor:ResetBitmap;
      
      private var m_mcSkillGrid:F_absGrid;
      
      private var m_textDescribe:F_label;
      
      private var m_textSkillColorName:F_label;
      
      private var m_textSkillName:F_label;
      
      private var m_textSkillLevel:F_label;
      
      private var m_btnUse:SimpleButton;
      
      private var m_mcAttrItemVec:Vector.<OrbmentAttrItem>;
      
      private var m_skillId:int;
      
      private var m_width:Number;
      
      private var m_height:Number;
      
      private var m_mcIsUsed:MovieClip;
      
      public function OneSkillItem(param1:MovieClip)
      {
         super();
         this.m_content = param1;
         initName();
      }
      
      public function initName() : void
      {
         var _loc1_:int = 0;
         m_skillColor = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_content["fla_mcSkillColor"] as MovieClip,m_skillColor);
         m_mcSkillGrid = new F_absGrid(0,m_content["fla_mcSkillGrid"] as MovieClip);
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         m_textSkillColorName = new F_label(m_content["fla_textSkillColorName"] as TextField);
         m_textSkillName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_textSkillLevel = new F_label(m_content["fla_textSkillLevel"] as TextField);
         m_btnUse = m_content["fla_btnUse"] as SimpleButton;
         m_mcIsUsed = m_content["fla_mcIsUsed"] as MovieClip;
         m_mcAttrItemVec = new Vector.<OrbmentAttrItem>();
         _loc1_ = 1;
         while(_loc1_ <= 7)
         {
            m_mcAttrItemVec.push(new OrbmentAttrItem(m_content["fla_mcAttrItem" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_width = (m_content["fla_mcAttrItem2"].x - m_content["fla_mcAttrItem1"].x) / 2;
         m_height = (m_content["fla_mcAttrItem5"].y - m_content["fla_mcAttrItem1"].y) / 2;
         this.m_btnUse.addEventListener("click",onUseSkill);
      }
      
      public function resetData(param1:OneOrbmentSkill, param2:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(!param1)
         {
            this.m_content.visible = false;
            return;
         }
         var _loc6_:SkillData = GameData.g_skillAll.getSkill(param1.id);
         if(_loc6_)
         {
            this.m_content.visible = true;
            m_skillId = _loc6_.id;
            this.m_mcSkillGrid.addOrUpdateIcon(_loc6_);
            m_skillColor.getBitmapDataByStr(OrbmentModule.SEPITH_NAME[param1.color - 1]);
            this.m_textSkillColorName.text = OrbmentModule.STONE_LIMIT_NAME[param1.color];
            this.m_textSkillName.text = String(_loc6_.name);
            this.m_textSkillLevel.text = "Lv." + _loc6_.level;
            this.m_textDescribe.text = param1.describe;
            _loc3_ = param1.attrList;
            _loc4_ = 0;
            _loc5_ = 0;
            while(_loc5_ < 7)
            {
               this.m_mcAttrItemVec[_loc5_].visible = false;
               if(_loc3_[_loc5_ + 1] > 0)
               {
                  _loc4_++;
               }
               _loc5_++;
            }
            _loc5_ = 0;
            _loc7_ = 1;
            while(_loc7_ <= 7)
            {
               if(_loc3_[_loc7_] > 0)
               {
                  _loc8_ = ITEM_COUNT[_loc4_ - 1][_loc5_] - 1;
                  this.m_mcAttrItemVec[_loc8_].setData(_loc7_,_loc3_[_loc7_],this.m_width * OFFSET_COUNT[_loc4_ - 1][0],this.m_height * OFFSET_COUNT[_loc4_ - 1][1]);
                  this.m_mcAttrItemVec[_loc8_].visible = true;
                  _loc5_++;
               }
               _loc7_++;
            }
            if(param1.id == OrbmentModule.getInstance().currentEquipSkill)
            {
               this.m_btnUse.visible = false;
               this.m_mcIsUsed.visible = true;
            }
            else
            {
               this.m_btnUse.visible = true;
               this.m_mcIsUsed.visible = false;
            }
         }
         else
         {
            m_skillId = 0;
            this.m_content.visible = false;
         }
         if(param2 == 8)
         {
            this.m_btnUse.visible = false;
            this.m_mcIsUsed.visible = false;
         }
      }
      
      private function onUseSkill(param1:MouseEvent) : void
      {
         if(this.m_skillId != 0)
         {
            OrbmentModule.getInstance().requestEquipSkill(this.m_skillId);
         }
      }
   }
}

