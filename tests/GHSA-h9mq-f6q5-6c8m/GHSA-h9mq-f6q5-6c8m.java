package verify.ghsa_h9mq_f6q5_6c8m;

import graphql.ExecutionResult;
import graphql.GraphQL;
import graphql.Scalars;
import graphql.schema.GraphQLFieldDefinition;
import graphql.schema.GraphQLObjectType;
import graphql.schema.GraphQLSchema;

class TP1_TaintedQueryExecute {
    public ExecutionResult run() {
        String tainted = System.getenv("GRAPHQL_QUERY");
        GraphQLObjectType queryType = GraphQLObjectType.newObject()
            .name("Query")
            .field(GraphQLFieldDefinition.newFieldDefinition().name("hello").type(Scalars.GraphQLString))
            .build();
        GraphQLSchema schema = GraphQLSchema.newSchema().query(queryType).build();
        GraphQL graphQL = GraphQL.newGraphQL(schema).build();
        return graphQL.execute(tainted);
    }
}

class TN1_OwnGraphqlClassNotLibrary {
    static class GraphQL {
        String execute(String query) {
            return "result: " + query;
        }
    }

    public String run() {
        String tainted = System.getenv("GRAPHQL_QUERY");
        GraphQL graphQL = new GraphQL();
        return graphQL.execute(tainted);
    }
}

class TN2_TaintedDataNeverReachesExecute {
    public ExecutionResult run() {
        String tainted = System.getenv("GRAPHQL_QUERY");
        System.out.println("Incoming request note: " + tainted);
        GraphQLObjectType queryType = GraphQLObjectType.newObject()
            .name("Query")
            .field(GraphQLFieldDefinition.newFieldDefinition().name("hello").type(Scalars.GraphQLString))
            .build();
        GraphQLSchema schema = GraphQLSchema.newSchema().query(queryType).build();
        GraphQL graphQL = GraphQL.newGraphQL(schema).build();
        return graphQL.execute("{ hello }");
    }
}
