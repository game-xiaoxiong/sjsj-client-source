package data.soul
{
   import utils.StringUtil;
   
   public class SoulTreasureGodXmlData
   {
      
      private var m_iPosition:int;
      
      private var m_arrMaterial:Array;
      
      private var m_idSkill:int;
      
      private var m_iPercent:int;
      
      private var m_strName:String;
      
      private var m_strDisc:String;
      
      public function SoulTreasureGodXmlData()
      {
         super();
      }
      
      public function get Position() : int
      {
         return this.m_iPosition;
      }
      
      public function get Material() : Array
      {
         return this.m_arrMaterial;
      }
      
      public function get SkillID() : int
      {
         return this.m_idSkill;
      }
      
      public function get Percent() : int
      {
         return this.m_iPercent;
      }
      
      public function get Name() : String
      {
         return this.m_strName;
      }
      
      public function get Disc() : String
      {
         return this.m_strDisc;
      }
      
      public function parseXML(param1:Object) : void
      {
         this.m_iPosition = int(param1["Position"]);
         this.m_idSkill = int(param1["SkillID"]);
         this.m_iPercent = int(param1["SkillPercent"]);
         this.m_strName = String(param1["SkillName"]);
         this.m_strDisc = String(param1["SkillDisc"]);
         this.m_arrMaterial = StringUtil.extractStringToArrayInArray(param1["Material"]);
      }
   }
}

