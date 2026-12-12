package DataStructure
{
   public class Tree
   {
      
      private var m_rootNode:TreeNode;
      
      private var m_flagNode:TreeNode;
      
      public function Tree(param1:TreeNode)
      {
         super();
         this.m_rootNode = param1;
         this.m_flagNode = this.m_rootNode;
      }
      
      public function appendChild(param1:TreeNode) : void
      {
         this.m_flagNode.appendChild(param1);
      }
      
      public function down() : Boolean
      {
         if(Boolean(this.m_flagNode))
         {
            this.m_flagNode = this.m_flagNode.nextChild();
            return true;
         }
         return false;
      }
      
      public function up() : Boolean
      {
         if(Boolean(this.m_flagNode))
         {
            this.m_flagNode = this.m_flagNode.parent;
            return true;
         }
         return false;
      }
      
      public function bro() : Boolean
      {
         if(Boolean(this.m_flagNode) && Boolean(this.m_flagNode.parent))
         {
            this.m_flagNode = this.m_flagNode.parent.nextChild();
            return true;
         }
         return false;
      }
   }
}

