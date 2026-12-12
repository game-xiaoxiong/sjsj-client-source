package func.newYear2026
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class NewYear2026ShareItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_txtName:TextField;
      
      public function NewYear2026ShareItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcAvatarHolder = m_content["fla_mcHead"];
         m_mcAvatarHolder.gotoAndStop(1);
         m_txtName = m_content["fla_txtName"];
         m_content.visible = false;
      }
      
      public function update(param1:Array) : void
      {
         var _loc2_:PropBaseData = null;
         if(param1)
         {
            _loc2_ = GameData.g_propList.getProp(param1[1]);
            m_txtName.htmlText = "<font color=\'#9900FF\'>" + param1[0] + "</font>赠送了你一张<font color=\'#FF0000\'>" + _loc2_.name + "</font>";
            m_mcAvatarHolder.gotoAndStop(param1[2] + 1);
            m_content.visible = true;
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

